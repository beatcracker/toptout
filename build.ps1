#Requires -Version 7.4.6

# PSScriptAnalyzer doesn't handle scriptblocks well
[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseUsingScopeModifierInNewRunspaces', '')]
[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSReviewUnusedParameter', '')]

[CmdletBinding()]
param(
    [Parameter(Position = 0, ValueFromRemainingArguments)]
    [ArgumentCompleter({
        param($commandName, $parameterName, $wordToComplete, $commandAst, $fakeBoundParameters)

        $ast = [System.Management.Automation.Language.Parser]::ParseFile($PSCommandPath, [ref]$null, [ref]$null)

        foreach ($command in $ast.FindAll({
            param($node)
            $node -is [System.Management.Automation.Language.CommandAst] -and $node.GetCommandName() -eq 'task'
        }, $true)) {
            $name = $command.CommandElements[1]
            if ($name -is [System.Management.Automation.Language.StringConstantExpressionAst] -and
                $name.Value.StartsWith($wordToComplete, [StringComparison]::OrdinalIgnoreCase)) {
                [System.Management.Automation.CompletionResult]::new($name.Value, $name.Value, 'ParameterValue', $name.Value)
            }
        }
    })]
    [string[]]$Tasks
)

$LF = "`n"
$PackageDirPath = "$PSScriptRoot/.packages"
$Dependencies = [ordered]@{
    InvokeBuild      = '5.14.23'
    Pester           = '6.2.0'
    PSScriptAnalyzer = '1.25.0'
}

function Get-PaddedString {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true, ValueFromPipeline = $true, Position = 0)]
        [string[]]$InputObject,

        [Parameter(Position = 1)]
        [ValidateNotNullOrEmpty()]
        [int]$Width = $(
            if ($host.UI.RawUI.WindowSize.Width) {
                $host.UI.RawUI.WindowSize.Width
            }
            else {
                79
            }
        ),

        [Parameter(Position = 2)]
        [ValidateNotNullOrEmpty()]
        [string]$PaddingChar = '-'
    )

    Process {
        foreach ($item in $InputObject) {
            $item.PadLeft(
                $item.Length + [System.Math]::Floor($Width / 2 - $item.Length / 2),
                $PaddingChar
            ).PadRight(
                $Width,
                $PaddingChar
            )
        }
    }
}


# Invoke-Build loads this file to define tasks. Direct calls bootstrap it.
if ([System.IO.Path]::GetFileName($MyInvocation.ScriptName) -ne 'Invoke-Build.ps1') {
    $ErrorActionPreference = 'Stop'

    [void][System.IO.Directory]::CreateDirectory($PackageDirPath)
    foreach ($dependency in $Dependencies.GetEnumerator()) {
        $manifest = "$PackageDirPath/$($dependency.Key)/$($dependency.Value)/$($dependency.Key).psd1"
        if (-not [System.IO.File]::Exists($manifest)) {
            Write-Information "Restoring $($dependency.Key) $($dependency.Value)" -InformationAction Continue
            Save-PSResource -Name $dependency.Key -Version $dependency.Value -Path $PackageDirPath -TrustRepository -AcceptLicense -ErrorAction Stop
        }
    }

    $env:PSModulePath = "$PackageDirPath$([System.IO.Path]::PathSeparator)$env:PSModulePath"

    & "$PackageDirPath/InvokeBuild/$($Dependencies.InvokeBuild)/Invoke-Build.ps1" -File $PSCommandPath -Task $Tasks
    return
}

#region Build output customization

# Set custom task header
Set-BuildHeader {
    Param($Path)

    Write-Build Magenta (
        '{1}{0}{1}' -f ("=::[ $Path ]::=" | Get-PaddedString -Width 100), [System.Environment]::NewLine
    )
}

#endregion

#region Tasks

# Suppress Redocly's promotional and update notifications.
$env:REDOCLY_SUPPRESS_NOTIFICATIONS = 'true'

function Format-Code {
    param([switch]$Check)

    Import-Module "$PackageDirPath/PSScriptAnalyzer/$($Dependencies.PSScriptAnalyzer)/PSScriptAnalyzer.psd1" -ErrorAction Stop
    $settings = @{ IncludeRules = @('PSAvoidTrailingWhitespace', 'PSUseConsistentWhitespace') }
    $files = @("$BuildRoot/build.ps1") +
        @([IO.Directory]::GetFiles("$BuildRoot/helpers", '*.ps1')) +
        @([IO.Directory]::GetFiles("$BuildRoot/tests", '*.ps1'))

    foreach ($file in $files) {
        $original = [IO.File]::ReadAllText($file)
        $formatted = Invoke-Formatter -ScriptDefinition $original -Settings $settings
        if ($original -cne $formatted) {
            if ($Check) { throw "Formatting needed: $file" }
            [IO.File]::WriteAllText($file, $formatted, [Text.UTF8Encoding]::new($false))
        }
    }
}

function Format-Python {
    param([switch]$Check)

    $ruff = 'ruff@0.17.3'
    $source = "$BuildRoot/helpers"
    $lintArgs = @('check', '--select', 'E4,E7,E9,F,I,UP,B')
    $formatArgs = @('format')

    if ($Check) {
        $formatArgs += '--check'
    }
    else {
        $lintArgs += '--fix'
    }

    exec { & uvx $ruff @lintArgs $source }
    exec { & uvx $ruff @formatArgs $source }
}

task fmt-code {
    Format-Code
    Format-Python
}

task test-code-format {
    Format-Code -Check
    Format-Python -Check
}

function Format-DataOrder {
    param([switch]$Check)

    $mode = if ($Check) { '--check' } else { '--fix' }
    exec {
        & uv run --locked --script "$BuildRoot/helpers/order-json.py" $mode
    }
}

task fmt-data-order { Format-DataOrder }
task test-data-order { Format-DataOrder -Check }

task . -Jobs @(
    'test'
    'content'
    'api'
)

task content -Jobs  @(
    'content-readme'
    'content-shell'
)

task api -Jobs @(
    'api-json'
    'api-schema-lint'
    'api-schema-bundle'
)

task test -Jobs @(
    'test-schema'
    'test-code'
    'test-code-format'
    'test-data'
    'test-data-order'
    'test-text-eof'
)

task clean {
    Write-Build Yellow 'Clearing local package directory'
    Remove-BuildItem $PackageDirPath
}

task test-text-eof {
    # EditorConfig checks for a final newline, but not for excess blank lines at EOF.
    $entries = (& git -C $BuildRoot ls-files --eol -z) -split "`0"
    if ($LASTEXITCODE -ne 0) { throw 'Could not list tracked files' }

    $violations = @(
        foreach ($entry in $entries) {
            if (-not $entry -or $entry.StartsWith('i/-text ')) { continue }

            $path = ($entry -split "`t", 2)[1]
            $bytes = [IO.File]::ReadAllBytes([IO.Path]::Combine($BuildRoot, $path))
            if ($bytes.Length -eq 0) { continue }

            if ($bytes[-1] -ne 10 -or ($bytes.Length -gt 1 -and $bytes[-2] -eq 10)) {
                $path
            }
        }
    )

    if ($violations.Count) {
        throw "Expected exactly one final LF: $($violations -join ', ')"
    }
}

task test-schema {
    Write-Build White 'Testing JSON Schema'

    exec {
        & jsonschema metaschema "$BuildRoot/schema/toptout.schema.json" --format-assertion
    }

    exec {
        & jsonschema lint "$BuildRoot/schema/toptout.schema.json" --only unknown_keywords_prefix --only unknown_local_ref --only invalid_external_ref
    }
}

task test-code {
    $TestPath = "$BuildRoot/tests/code.tests.ps1"
    $PesterPath = "$PackageDirPath/Pester/$($Dependencies.Pester)/Pester.psd1"
    $AnalyzerPath = "$PackageDirPath/PSScriptAnalyzer/$($Dependencies.PSScriptAnalyzer)/PSScriptAnalyzer.psd1"
    $Result = ForEach-Object -UseNewRunspace -Parallel {
        $Global:ErrorActionPreference = 'Stop'

        Import-Module -Name $using:PesterPath -ErrorAction Stop
        Import-Module -Name $using:AnalyzerPath -ErrorAction Stop

        Invoke-Pester -Path $using:TestPath -Output Detailed -PassThru
    }

    assert($Result.FailedCount -eq 0) ('Failed tests: {0}' -f $Result.FailedCount)
}

task test-data {
    $TestPath = "$BuildRoot/tests/data.tests.ps1"
    $PesterPath = "$PackageDirPath/Pester/$($Dependencies.Pester)/Pester.psd1"
    $Result = ForEach-Object -UseNewRunspace -Parallel {
        $Global:ErrorActionPreference = 'Stop'

        Import-Module -Name $using:PesterPath -ErrorAction Stop

        Invoke-Pester -Path $using:TestPath -Output Detailed -PassThru
    }

    assert($Result.FailedCount -eq 0) ('Failed tests: {0}' -f $Result.FailedCount)
}

task content-readme {
    . "$BuildRoot/helpers/common.ps1"
    . "$BuildRoot/helpers/readme.ps1"

    $ReadmePath = "$BuildRoot/README.md"
    $DataDir = "$BuildRoot/data"

    $DataFiles = Get-ChildItem $DataDir -Filter '*.json' -File |
    # HACK: Quick fix for x-plat locale-based sorting issues - avoid '.' in compared strings
    # https://github.com/PowerShell/PowerShell/issues/8824
    # https://aakinshin.net/posts/how-sorting-order-depends-on-runtime-and-operating-system/
    Sort-Object -Property BaseName

    Write-Build White ('Processing data files: {0}' -f $DataFiles.Count)
    $DataFiles | ForEach-Object {
        Write-Build Gray ('  - {0}' -f $_.Name)
    }

    $data = $DataFiles | ForEach-Object {
        $_ | Get-Content -Raw | ConvertFrom-Json -Depth 100 -AsHashtable
    } | Group-Object -Property category_name -AsHashTable -AsString

    $Categories = $data.Keys | Sort-Object

    $document = $(
        @'
<p align="center">
  <img id="logo" src="https://raw.githubusercontent.com/beatcracker/toptout/master/media/toptout.png">
</p>

<p align="center">
  <a href="https://github.com/beatcracker/toptout/actions?query=workflow%3ATests"><img alt="GitHub Actions status" src="https://github.com/beatcracker/toptout/workflows/Tests/badge.svg"></a>
  <a href="https://twitter.com/toptout_me"><img alt="Twitter Follow" src="https://img.shields.io/twitter/follow/toptout_me?style=social"></a>
</p>

<p align="center">
  <a href="#telemetry-channels" data-href="#/?id=telemetry-channels">Awesome list</a> • <a href="https://github.com/beatcracker/toptout/blob/master/examples/">Scripts</a> • <a href="https://toptout.me/api-docs">API</a> • <a href="/data/README.md" data-href="#/data/README">JSON data format</a> • <a href="/.github/CONTRIBUTING.md" data-href="#/.github/CONTRIBUTING.md">Contributing</a>
</p>

# Easily opt-out from telemetry collection

Telemetry in software projects is a polarized issue: on the one hand it allows developers to improve their work by collecting various metrics, on the other hand - nobody likes to be spied on.
The goal of this project is to put you in control. See what data is collected by the tools you use and decide if you want to share it. Then use methods provided here to opt-in or opt-out.

## Usage

This project collects data about telemetry in applications in [machine-readable format](/data/) and makes it easy to create derivative works such as awesome-lists, configuration scripts, APIs, etc.
What you can do with it is only limited by your imagination. Here are several examples to get you started:

### 📜 Awesome list

The page you see has an [awesome-list of telemetry channels](#telemetry-channels) in various apps.

### 🧯 Scripts

[Scripts](https://github.com/beatcracker/toptout/blob/master/examples/) to disable all known telemetry channels in your shell session.

<p align="center">
  <img id="script" src="https://raw.githubusercontent.com/beatcracker/toptout/master/media/script.png">
</p>

### 🚧 API

Get telemetry configuration data via API! See [openapi.yaml](https://github.com/beatcracker/toptout/blob/master/docs/api-docs/openapi.yaml) definition and try it online using [RapiDoc](https://toptout.me/api-docs).

Or try it in your shell! ⬇️

```shell
curl -X GET 'https://toptout.me/api/telemetry/id/powershell-core/' -H 'accept: application/json'
```

### 🤔 Future plans

- Automated tool that can ingest the data from the API. You could run it on your machine to detect and configure telemetry in all supported products.
  - 🚧 [nikvoronin/toptout-cli](https://github.com/nikvoronin/toptout-cli)
- ???

## Details

### JSON data format

JSON telemetry data format description: [data/README](/data/README.md)

### Contributing

If the tool you're using is not here you can easily add it by creating a new JSON file describing its telemetry data channels. Pull requests are welcome!

See [CONTRIBUTING](/.github/CONTRIBUTING.md) for details on adding new telemetry data and running tests.

## Contributors

- Emanuel Bronshtein ([emanuelb](https://github.com/emanuelb), [e3amn2l](https://twitter.com/e3amn2l))

  [Telemetry definitions](https://github.com/beatcracker/toptout/issues/created_by/emanuelb)

- Lars Wirzenius (https://liw.fi, [liw](https://toot.liw.fi/@liw))

  [Readme review](https://liw.fi/readme-review/)

## Related projects

- [Console Do Not Track (DNT)](https://consoledonottrack.com)

  A proposed unified standard for opting out of telemetry for TUI/console apps: `export DO_NOT_TRACK=1`

  Git: [git.eeqj.de/sneak/consoledonottrack.com](https://git.eeqj.de/sneak/consoledonottrack.com)

- [privacy.sexy](https://privacy.sexy/)

  Web tool to enforce privacy & security best-practices on Windows, because privacy is sexy 🍑🍆

  GitHub: [undergroundwires/privacy.sexy](https://github.com/undergroundwires/privacy.sexy)

- [Distro Telemetry Watch](https://www.summertime.tech/dtw.EN.html)

  List of Linux distributions, ranked by included telemetry.

- [rljacobson/OptOutEnv](https://github.com/rljacobson/OptOutEnv)

  A lot of software enables telemetry by default unless an environment variable is set. This repository collects telemetry opt-out environment variables from across the web.

- [herrbischoff/telemetry](https://github.com/herrbischoff/telemetry)

  How to disable most data collection happening in your software and on your devices.

- [rfletcher/cli-privacy](https://github.com/rfletcher/cli-privacy)

  CLI Privacy: Opt-out of third-party tracking in your terminal.

'@
        '## Telemetry channels' | Add-Newline
        'Below is automatically generated list of known telemetry channels for various applications.' | Add-Newline
        'Total count: **{0}**' -f $DataFiles.Count | Add-Newline

        $Categories | ForEach-Object {
            # https://gist.github.com/asabaylus/3071099#gistcomment-1593627
            # https://github.com/jch/html-pipeline/blob/master/lib/html/pipeline/toc_filter.rb

            '- [{0}](#{1})' -f $_, ($_ | ConvertTo-Anchor)
            $data.$_.name | ForEach-Object {
                '  - [{0}](#{1})' -f $_, ($_ | ConvertTo-Anchor)
            }
        }

        Add-Newline

        $Categories | ForEach-Object {
            '## {0}' -f $_ | Add-Newline

            $data.$_ | Sort-Object -Property id | ForEach-Object {
                $_ | ConvertTo-Readme
            }
        }
    )

    Write-Build White 'Generating MARKDOWN:'
    Write-Build Gray ('  - {0}: {1}' -f 'README.md', $ReadmePath)
    ($document -join $LF).Trim() + $LF | Out-File -LiteralPath $ReadmePath -Encoding utf8NoBOM -NoNewline -Force
}

task content-shell {
    . "$BuildRoot/helpers/common.ps1"
    . "$BuildRoot/helpers/shell.ps1"

    $DataDir = "$BuildRoot/data"
    $ShellScriptDir = "$BuildRoot/examples"

    $DataFiles = Get-ChildItem $DataDir -Filter '*.json' -File |
    # HACK: Quick fix for x-plat locale-based sorting issues - avoid '.' in compared strings
    # https://github.com/PowerShell/PowerShell/issues/8824
    # https://aakinshin.net/posts/how-sorting-order-depends-on-runtime-and-operating-system/
    Sort-Object -Property BaseName

    Write-Build White ('Processing data files: {0}' -f $DataFiles.Count)
    $DataFiles | ForEach-Object {
        Write-Build Gray ('  - {0}' -f $_.Name)
    }

    $data = $DataFiles | ForEach-Object {
        $_ | Get-Content -Raw | ConvertFrom-Json -Depth 100 -AsHashtable
    } | Group-Object -Property category_name -AsHashTable -AsString

    $Categories = $data.Keys | Sort-Object

    $ShellList = @(
        'bash'
        'pwsh'
    )

    Write-Build White ('Generating SHELL SCRIPT(s): {0}' -f $ShellList.Count)

    foreach ($Shell in $ShellList) {
        $ShellScript = $Categories | Sort-Object | ForEach-Object -Begin {
            Get-ShellScriptHelper -Shell $Shell
        } -Process {
            $data.$_ | Sort-Object -Property id | ConvertTo-ShellScript -Shell $Shell
        }

        $ShellScriptName = 'toptout_{0}.{1}' -f $Shell, ($Shell | Get-ShellScriptExtension)

        Write-Build Gray ('  - {0}: {1}' -f $Shell, "$ShellScriptDir/$ShellScriptName")
        ($ShellScript -join $LF).Trim() + $LF | Out-File -LiteralPath "$ShellScriptDir/$ShellScriptName" -Encoding utf8NoBOM -NoNewline -Force
    }
}

function Write-ApiJson {
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [string]$InputObject,
        [Parameter(Mandatory)]
        [string]$LiteralPath
    )

    process {
        [IO.File]::WriteAllText($LiteralPath, $InputObject + $LF, [Text.UTF8Encoding]::new($false))
    }
}

task api-json {
    . "$BuildRoot/helpers/common.ps1"

    $DataDir = "$BuildRoot/data"
    $ApiDir = "$BuildRoot/docs/api"

    Remove-BuildItem $ApiDir

    $DataFiles = Get-ChildItem $DataDir -Filter '*.json' -File |
    # HACK: Quick fix for x-plat locale-based sorting issues - avoid '.' in compared strings
    # https://github.com/PowerShell/PowerShell/issues/8824
    # https://aakinshin.net/posts/how-sorting-order-depends-on-runtime-and-operating-system/
    Sort-Object -Property BaseName

    Write-Build White ('Processing data files: {0}' -f $DataFiles.Count)
    $DataFiles | ForEach-Object {
        Write-Build Gray ('  - {0}' -f $_.Name)
    }

    $data = $DataFiles | ForEach-Object {
        $_ | Get-Content -Raw | ConvertFrom-Json -Depth 100
    }

    Write-Build White 'Generating API'

    Write-Build White '  category/'
    New-Item -Path "$ApiDir/category" -ItemType Directory > $null
    $data.category_id | Sort-Object -Unique | ConvertTo-Json -Depth 100 -Compress |
    Write-ApiJson -LiteralPath "$ApiDir/category/index.json"

    Write-Build White '  id/'
    New-Item -Path "$ApiDir/id" -ItemType Directory > $null
    @($data.id) | ConvertTo-Json -Depth 100 -Compress |
    Write-ApiJson -LiteralPath "$ApiDir/id/index.json"

    Write-Build White '  telemetry/'
    New-Item -Path "$ApiDir/telemetry" -ItemType Directory > $null
    ConvertTo-Json -InputObject @($data) -Depth 100 -Compress |
    Write-ApiJson -LiteralPath "$ApiDir/telemetry/index.json"

    Write-Build White '  telemetry/id/'
    $data | ForEach-Object {
        $id = $_.id

        Write-Build White "    $id/"
        New-Item -Path "$ApiDir/telemetry/id/$id" -ItemType Directory > $null

        $_ | ConvertTo-Json -Depth 100 -Compress |
        Write-ApiJson -LiteralPath "$ApiDir/telemetry/id/$id/index.json"
    }

    Write-Build White '  telemetry/category/'
    $data_by_category_id = $data | Group-Object -Property category_id
    $data_by_category_id | ForEach-Object {
        $category_id = $_.Name

        Write-Build White "    $category_id/"
        New-Item -Path "$ApiDir/telemetry/category/$category_id" -ItemType Directory > $null

        ConvertTo-Json -InputObject @($_.Group) -Depth 100 -Compress |
        Write-ApiJson -LiteralPath "$ApiDir/telemetry/category/$category_id/index.json"
    }
}

task api-schema-lint {
    Write-Build White 'Linting OpenAPI schema'

    exec {
        $cmd = @(
            'lint'
            "$BuildRoot/schema/openapi.yaml"
            "--config=$BuildRoot/schema/redocly.yaml"
        )
        & 'redocly' @cmd
    }
}

task api-schema-bundle {
    Write-Build White 'Bundling OpenAPI schema'

    exec {
        $cmd = @(
            'bundle'
            "$BuildRoot/schema/openapi.yaml"
            '--output'
            "$BuildRoot/docs/api-docs/openapi.yaml"
            "--config=$BuildRoot/schema/redocly.yaml"
        )
        & 'redocly' @cmd
    }
}

#endregion
