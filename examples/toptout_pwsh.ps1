#Requires -Version 5

<#
.Synopsis
    Toptout shell script: Disable known telemetry channels for apps

.Link
    https://toptout.me

.Parameter Env
    Set environment variables that disable telemetry

.Parameter Exec
    Execute shell commands that disable telemetry

.Parameter ShowLog
    Show operation log

.Example
    toptout_pwsh.ps1 -Env -WhatIf

    Set environment variables, dry run.

.Example
    toptout_pwsh.ps1 -Exec -WhatIf

    Execute commands, dry run.

.Example
    toptout_pwsh.ps1 -Env -Exec -ShowLog

    Set environment variables and execute commands, verbose log.

.Example
    toptout_pwsh.ps1 -Env -Exec

    Set environment variables and execute commands, silent.
#>

[CmdletBinding(SupportsShouldProcess = $true)]
Param(
    [switch]$Env,
    [switch]$Exec,
    [switch]$ShowLog
)

function Get-OsMoniker {
    if ($IsCoreCLR) {
        if ($IsWindows) {
            'windows'
        }
        elseif ($IsLinux) {
            'linux'
        }
        elseif ($IsMacOS) {
            'macos'
        }
    }
    else {
        'windows'
    }
}

function Test-InPath {
    Param(
        [switch]$ShowLog
    )

    foreach ($item in $args) {
        if ($ShowLog) { Write-Host "  Cheking if '$item' is in PATH: " -ForegroundColor Gray -NoNewLine }
        if (Get-Command -Name $item -CommandType Application -ErrorAction SilentlyContinue) {
            if ($ShowLog) { Write-Host $true -ForegroundColor DarkGreen }
            return $true
        }
        if ($ShowLog) { Write-Host $false -ForegroundColor DarkYellow }
    }
    return $false
}

function Invoke-ShellCommand {
    [CmdletBinding(SupportsShouldProcess = $true)]
    Param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Command,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string[]]$Arguments,

        [switch]$ShowLog
    )

    $LoggedCommand = "$Command $Arguments"

    if ($PSCmdlet.ShouldProcess($LoggedCommand, 'Execute command')) {
        if ($ShowLog) {
            Write-Host 'Executing command           : ' -ForegroundColor DarkGreen -NoNewline
            Write-Host $LoggedCommand -ForegroundColor DarkYellow
        }

        $ret = Start-Process -FilePath $Command -ArgumentList $Arguments -NoNewWindow -Wait

        if ($ShowLog) {
            Write-Host $ret -ForegroundColor White
        }
    }
}

function Set-EnvVar {
    [CmdletBinding(SupportsShouldProcess = $true)]
    Param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Value,

        [switch]$ShowLog
    )

    $IsEmpty = [string]::IsNullOrEmpty($Value)
    $EnvVar = "$Name=$Value"

    if ($PSCmdlet.ShouldProcess($EnvVar, 'Modify environment variable')) {
        if ($ShowLog) {
            if ($IsEmpty) {
                Write-Host 'Removing environment variable : ' -ForegroundColor DarkGreen -NoNewline
                Write-Host $Name -ForegroundColor DarkYellow
            }
            else {
                Write-Host 'Setting environment variable  : ' -ForegroundColor DarkGreen -NoNewline
                Write-Host $EnvVar -ForegroundColor DarkYellow
            }
        }

        [System.Environment]::SetEnvironmentVariable($Name, $Value)
    }
}

if (-not $PSBoundParameters.Count) {
    Get-Help $PSCmdlet.MyInvocation.MyCommand.Definition -Examples
    return
}

if ($ShowLog) {
@"
    ______            __              __
   /_  __/___  ____  / /_____  __  __/ /_
    / / / __ \/ __ \/ __/ __ \/ / / / __/
   / / / /_/ / /_/ / /_/ /_/ / /_/ / /_
  /_/  \____/ .___/\__/\____/\__,_/\__/
            /_/
"@ | Write-Host -ForegroundColor Magenta

@"

Easily opt-out from telemetry collection
________________________________________

           https://toptout.me
________________________________________

Current settings:

  Set environment variables: $Env
  Execute commands         : $Exec
  Verbose                  : $ShowLog
  Dry run                  : $WhatIfPreference
________________________________________

"@ | Write-Host
}

# Canvas LMS
# https://github.com/instructure/canvas-lms

# Usage data
# https://github.com/instructure/canvas-lms/blob/master/lib/tasks/db_load_data.rake
if ($Env) {
    Set-EnvVar -Name 'CANVAS_LMS_STATS_COLLECTION' -Value 'opt_out' -ShowLog:$ShowLog
}

# Eternal Terminal
# https://github.com/MisterTea/EternalTerminal

# Crash data
if ($Env) {
    Set-EnvVar -Name 'ET_NO_TELEMETRY' -Value '1' -ShowLog:$ShowLog
}

# Firefox
# https://www.mozilla.org/firefox/

# Enable policies (macOS)
# https://github.com/mozilla/policy-templates/tree/master/mac
switch (Get-OsMoniker) {
    'macos' {
        if ($Exec) {
            if (Test-InPath 'firefox' -ShowLog:$ShowLog) {
                if (Test-InPath 'defaults' -ShowLog:$ShowLog) {
                    Invoke-ShellCommand -Command 'defaults' -Arguments @('write', '/Library/Preferences/org.mozilla.firefox', 'EnterprisePoliciesEnabled', '-bool', 'TRUE') -ShowLog:$ShowLog
                }
            }
        }
    }
}

# Firefox
# https://www.mozilla.org/firefox/

# Usage data
# https://github.com/mozilla/policy-templates/blob/master/README.md
switch (Get-OsMoniker) {
    'macos' {
        if ($Exec) {
            if (Test-InPath 'firefox' -ShowLog:$ShowLog) {
                if (Test-InPath 'defaults' -ShowLog:$ShowLog) {
                    Invoke-ShellCommand -Command 'defaults' -Arguments @('write', '/Library/Preferences/org.mozilla.firefox', 'DisableTelemetry', '-bool', 'TRUE') -ShowLog:$ShowLog
                }
            }
        }
    }
}

# Homebrew
# https://brew.sh

# Usage data
if ($Env) {
    Set-EnvVar -Name 'HOMEBREW_NO_ANALYTICS' -Value '1' -ShowLog:$ShowLog
}

# Homebrew
# https://brew.sh

# Usage data (alternate environment variable)
# https://github.com/Homebrew/brew/blob/6ad92949e910041416d84a53966ec46b873e069f/Library/Homebrew/utils/analytics.sh#L38
if ($Env) {
    Set-EnvVar -Name 'HOMEBREW_NO_ANALYTICS_THIS_RUN' -Value '1' -ShowLog:$ShowLog
}

# Homebrew
# https://brew.sh

# Update check
# https://docs.brew.sh/Manpage
if ($Env) {
    Set-EnvVar -Name 'HOMEBREW_NO_AUTO_UPDATE' -Value '1' -ShowLog:$ShowLog
}

# LYNX VFX
# https://github.com/LucaScheller/VFX-LYNX

# Usage data
if ($Env) {
    Set-EnvVar -Name 'LYNX_ANALYTICS' -Value '0' -ShowLog:$ShowLog
}

# Microsoft 365 Apps for enterprise
# https://www.microsoft.com/en-us/microsoft-365/enterprise

# Diagnostic data
# https://learn.microsoft.com/en-us/microsoft-365-apps/privacy/manage-privacy-controls
switch (Get-OsMoniker) {
    'macos' {
        if ($Exec) {
            if (Test-InPath 'winword' -ShowLog:$ShowLog) {
                if (Test-InPath 'defaults' -ShowLog:$ShowLog) {
                    Invoke-ShellCommand -Command 'defaults' -Arguments @('write', 'com.microsoft.office', 'DiagnosticDataTypePreference', '-string', 'ZeroDiagnosticData') -ShowLog:$ShowLog
                }
            }
        }
    }
}

# Quickwit 0.6
# https://quickwit.io/

# Usage data
# https://quickwit.io/docs/0.6.5/reference/cli#qw_disable_telemetry
if ($Env) {
    Set-EnvVar -Name 'QW_DISABLE_TELEMETRY' -Value '1' -ShowLog:$ShowLog
}

# Automagica
# https://automagica.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'AUTOMAGICA_NO_TELEMETRY' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# AWS SAM CLI
# https://aws.amazon.com/serverless/sam/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'SAM_CLI_TELEMETRY' -Value '0' -ShowLog:$ShowLog
}

# Azure CLI
# https://learn.microsoft.com/en-us/cli/azure/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'AZURE_CORE_COLLECT_TELEMETRY' -Value '0' -ShowLog:$ShowLog
}

# Google Cloud SDK
# https://cloud.google.com/sdk

# Usage data
if ($Env) {
    Set-EnvVar -Name 'CLOUDSDK_CORE_DISABLE_USAGE_REPORTING' -Value 'true' -ShowLog:$ShowLog
}

# Hookdeck CLI v2
# https://hookdeck.com/

# Usage data
# https://github.com/hookdeck/hookdeck-cli/blob/c117a4d8e4e1694138f534b1aaca678e303d5413/pkg/hookdeck/client.go#L311-L324
if ($Env) {
    Set-EnvVar -Name 'HOOKDECK_CLI_TELEMETRY_DISABLED' -Value '1' -ShowLog:$ShowLog
}

# Hookdeck CLI (before v2)
# https://hookdeck.com/

# Usage data (historical)
# https://github.com/hookdeck/hookdeck-cli/blob/8c2e18bfd5d413e1d2418c5a73d56791b3bfb513/pkg/hookdeck/client.go
if ($Env) {
    Set-EnvVar -Name 'HOOKDECK_CLI_TELEMETRY_OPTOUT' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# Netdata
# https://www.netdata.cloud

# Usage data
if ($Env) {
    Set-EnvVar -Name 'DO_NOT_TRACK' -Value '1' -ShowLog:$ShowLog
}

# Netlify CLI
# https://netlify.com

# Usage and error telemetry
if ($Env) {
    Set-EnvVar -Name 'NETLIFY_TELEMETRY_DISABLED' -Value '1' -ShowLog:$ShowLog
}

# Scaleway CLI (v2)
# https://www.scaleway.com/en/cli/

# Usage data
if ($Exec) {
    if (Test-InPath 'scw' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'scw' -Arguments @('config', 'set', 'send-telemetry=false') -ShowLog:$ShowLog
    }
}

# Stripe CLI
# https://stripe.com/docs/stripe-cli

# Usage data
if ($Env) {
    Set-EnvVar -Name 'STRIPE_CLI_TELEMETRY_OPTOUT' -Value '1' -ShowLog:$ShowLog
}

# Tilt
# https://tilt.dev

# Usage data
if ($Env) {
    Set-EnvVar -Name 'DO_NOT_TRACK' -Value '1' -ShowLog:$ShowLog
}

# Mattermost Server
# https://mattermost.com/

# Diagnostic data
# https://docs.mattermost.com/administration-guide/manage/telemetry
if ($Env) {
    Set-EnvVar -Name 'MM_LOGSETTINGS_ENABLEDIAGNOSTICS' -Value 'false' -ShowLog:$ShowLog
}

# Mattermost Server
# https://mattermost.com/

# Security Update Check
# https://docs.mattermost.com/administration-guide/manage/telemetry
if ($Env) {
    Set-EnvVar -Name 'MM_SERVICESETTINGS_ENABLESECURITYFIXALERT' -Value 'false' -ShowLog:$ShowLog
}

# Aerospike
# https://aerospike.com/

# Standalone Telemetry Agent usage data
# https://github.com/aerospike/aerospike-telemetry-agent/blob/master/doc/README.md
if ($Exec) {
    if (Test-InPath '/opt/aerospike/telemetry/telemetry.py' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command '/opt/aerospike/telemetry/telemetry.py' -Arguments @('/etc/aerospike/telemetry.conf', '--disable') -ShowLog:$ShowLog
    }
}

# Feast
# https://feast.dev/

# Usage and error reports
if ($Env) {
    Set-EnvVar -Name 'FEAST_USAGE' -Value 'False' -ShowLog:$ShowLog
}

# Feast 0.10
# https://feast.dev/

# Usage and error reports
if ($Env) {
    Set-EnvVar -Name 'FEAST_TELEMETRY' -Value 'False' -ShowLog:$ShowLog
}

# InfluxDB 2
# https://www.influxdata.com/

# Usage data (InfluxDB 2)
# https://docs.influxdata.com/influxdb/v2/reference/config-options/
if ($Env) {
    Set-EnvVar -Name 'INFLUXD_REPORTING_DISABLED' -Value 'true' -ShowLog:$ShowLog
}

# InfluxDB 3 Core and Enterprise
# https://www.influxdata.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'INFLUXDB3_DISABLE_TELEMETRY_UPLOAD' -Value 'true' -ShowLog:$ShowLog
}

# Meltano
# https://www.meltano.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'MELTANO_SEND_ANONYMOUS_USAGE_STATS' -Value 'false' -ShowLog:$ShowLog
}

# Meltano
# https://www.meltano.com/

# Usage data (alternative environment variable)
# https://docs.meltano.com/reference/settings#disable_tracking
if ($Env) {
    Set-EnvVar -Name 'MELTANO_DISABLE_TRACKING' -Value 'true' -ShowLog:$ShowLog
}

# Quilt
# https://quiltdata.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'QUILT_DISABLE_USAGE_METRICS' -Value 'True' -ShowLog:$ShowLog
}

# TimescaleDB
# https://www.timescale.com/

# Usage data and automatic version checks
if ($Exec) {
    if (Test-InPath 'psql' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'psql' -Arguments @('-c', 'ALTER SYSTEM SET timescaledb.telemetry_level=off') -ShowLog:$ShowLog
    }
}

# aliBuild
# https://github.com/alisw/alibuild

# Usage data
if ($Env) {
    Set-EnvVar -Name 'ALIBUILD_NO_ANALYTICS' -Value '1' -ShowLog:$ShowLog
}

# Angular
# https://angular.dev/

# Usage data
# https://angular.dev/cli/analytics/disable
if ($Env) {
    Set-EnvVar -Name 'NG_CLI_ANALYTICS' -Value 'false' -ShowLog:$ShowLog
}

# Angular
# https://angular.dev/

# Workspace analytics
# https://angular.dev/cli/analytics/disable
if ($Exec) {
    if (Test-InPath 'ng' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'ng' -Arguments @('analytics', 'off') -ShowLog:$ShowLog
    }
}

# Angular
# https://angular.dev/

# Custom analytics (before Angular CLI v15)
# https://github.com/angular/angular-cli/blob/14.2.x/docs/design/analytics.md
if ($Env) {
    Set-EnvVar -Name 'NG_CLI_ANALYTICS_SHARE' -Value 'false' -ShowLog:$ShowLog
}

# Appc Daemon
# https://github.com/appcelerator/appc-daemon

# Usage data
if ($Env) {
    Set-EnvVar -Name 'APPCD_TELEMETRY' -Value '0' -ShowLog:$ShowLog
}

# App Center CLI
# https://github.com/microsoft/appcenter-cli/

# Usage data (command)
if ($Exec) {
    if (Test-InPath 'appcenter' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'appcenter' -Arguments @('telemetry', 'off') -ShowLog:$ShowLog
    }
}

# App Center CLI
# https://github.com/microsoft/appcenter-cli/

# Usage data (env. var)
# https://github.com/microsoft/appcenter-cli/blob/master/src/util/profile/telemetry.ts
if ($Env) {
    Set-EnvVar -Name 'MOBILE_CENTER_TELEMETRY' -Value 'off' -ShowLog:$ShowLog
}

# Arduino CLI
# https://docs.arduino.cc/arduino-cli/

# Update check
# https://docs.arduino.cc/arduino-cli/installation
if ($Env) {
    Set-EnvVar -Name 'ARDUINO_UPDATER_ENABLE_NOTIFICATION' -Value 'false' -ShowLog:$ShowLog
}

# AWS Amplify CLI (Gen 1)
# https://aws.amazon.com/amplify/

# Usage data
if ($Exec) {
    if (Test-InPath 'amplify' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'amplify' -Arguments @('configure', '--usage-data-off') -ShowLog:$ShowLog
    }
}

# Bot Framework CLI
# https://github.com/microsoft/botframework-cli

# Usage data
# https://github.com/microsoft/botframework-cli/tree/main/packages/cli#bf-configsettelemetry
if ($Env) {
    Set-EnvVar -Name 'BF_CLI_TELEMETRY' -Value 'false' -ShowLog:$ShowLog
}

# Capacitor
# https://capacitorjs.com

# Usage data
if ($Exec) {
    if (Test-InPath 'cap' -ShowLog:$ShowLog) {
        if (Test-InPath 'npx' -ShowLog:$ShowLog) {
            Invoke-ShellCommand -Command 'npx' -Arguments @('cap', 'telemetry', 'off') -ShowLog:$ShowLog
        }
    }
}

# Carbon Design System
# https://www.carbondesignsystem.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'CARBON_TELEMETRY_DISABLED' -Value '1' -ShowLog:$ShowLog
}

# choosenim
# https://github.com/dom96/choosenim

# Usage data
if ($Env) {
    Set-EnvVar -Name 'CHOOSENIM_NO_ANALYTICS' -Value '1' -ShowLog:$ShowLog
}

# CocoaPods
# https://cocoapods.org/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'COCOAPODS_DISABLE_STATS' -Value 'true' -ShowLog:$ShowLog
}

# Apache Cordova CLI
# https://cordova.apache.org

# Usage data
# https://cordova.apache.org/archive/docs/en/12.x-2025.01/reference/cordova-cli/#cordova-telemetry-command
if ($Exec) {
    if (Test-InPath 'cordova' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'cordova' -Arguments @('telemetry', 'off') -ShowLog:$ShowLog
    }
}

# Cube.js
# https://cube.dev/

# Usage data
# https://cube.dev/docs/reference/environment-variables#general
if ($Env) {
    Set-EnvVar -Name 'CUBEJS_TELEMETRY' -Value 'false' -ShowLog:$ShowLog
}

# Dagster
# https://dagster.io/

# Usage data (environment variable)
# https://github.com/dagster-io/dagster/blob/master/python_modules/dagit/dagit/telemetry.py
if ($Env) {
    Set-EnvVar -Name 'DAGSTER_DISABLE_TELEMETRY' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# .NET Interactive
# https://github.com/dotnet/interactive

# Usage data
if ($Env) {
    Set-EnvVar -Name 'DOTNET_INTERACTIVE_CLI_TELEMETRY_OPTOUT' -Value '1' -ShowLog:$ShowLog
}

# dotnet-svcutil
# https://docs.microsoft.com/en-us/dotnet/core/additional-tools/dotnet-svcutil-guide

# Usage data
if ($Env) {
    Set-EnvVar -Name 'DOTNET_SVCUTIL_TELEMETRY_OPTOUT' -Value '1' -ShowLog:$ShowLog
}

# DVC
# https://dvc.org/

# Usage Analytics
if ($Env) {
    Set-EnvVar -Name 'DVC_NO_ANALYTICS' -Value 'true' -ShowLog:$ShowLog
}

# Fastlane
# https://fastlane.tools/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'FASTLANE_OPT_OUT_USAGE' -Value 'YES' -ShowLog:$ShowLog
}

# Flagsmith API (historical self-hosted)
# https://flagsmith.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'ENABLE_TELEMETRY' -Value 'False' -ShowLog:$ShowLog
}

# Flutter
# https://flutter.dev/

# Analytics and crash reporting
if ($Exec) {
    if (Test-InPath 'flutter' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'flutter' -Arguments @('--disable-analytics') -ShowLog:$ShowLog
    }
}

# Flutter
# https://flutter.dev/

# Analytics and crash reporting (historical CLI config)
# https://flutter.googlesource.com/mirrors/flutter/+/refs/tags/3.22.0-27.0.pre/packages/flutter_tools/lib/runner.dart
if ($Exec) {
    if (Test-InPath 'flutter' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'flutter' -Arguments @('config', '--no-analytics') -ShowLog:$ShowLog
    }
}

# Gatsby
# https://www.gatsbyjs.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'GATSBY_TELEMETRY_DISABLED' -Value '1' -ShowLog:$ShowLog
}

# Go
# https://go.dev/

# Usage data
# https://go.dev/doc/telemetry
if ($Exec) {
    if (Test-InPath 'go' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'go' -Arguments @('telemetry', 'off') -ShowLog:$ShowLog
    }
}

# Hasura GraphQL engine
# https://hasura.io

# GraphQL Engine server usage data
# https://hasura.io/docs/2.0/deployment/graphql-engine-flags/reference/
if ($Env) {
    Set-EnvVar -Name 'HASURA_GRAPHQL_ENABLE_TELEMETRY' -Value 'false' -ShowLog:$ShowLog
}

# Humbug
# https://github.com/bugout-dev/humbug

# Usage data
# https://github.com/bugout-dev/humbug/issues/13
if ($Env) {
    Set-EnvVar -Name 'BUGGER_OFF' -Value '1' -ShowLog:$ShowLog
}

# ImageGear
# https://www.accusoft.com/products/imagegear-collection/imagegear/

# Usage data
# https://help.accusoft.com/ImageGear/v18.8/Linux/Installation.html
switch (Get-OsMoniker) {
    'linux' {
        if ($Env) {
            Set-EnvVar -Name 'IG_PRO_OPT_OUT' -Value 'YES' -ShowLog:$ShowLog
        }
    }
}

# Ionic CLI
# https://ionicframework.com/

# Usage data
if ($Exec) {
    if (Test-InPath 'ionic' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'ionic' -Arguments @('config', 'set', '--global', 'telemetry', 'false') -ShowLog:$ShowLog
    }
}

# MeiliSearch
# https://github.com/meilisearch/MeiliSearch

# Usage data
if ($Env) {
    Set-EnvVar -Name 'MEILI_NO_ANALYTICS' -Value 'true' -ShowLog:$ShowLog
}

# ML.NET CLI
# https://docs.microsoft.com/en-us/dotnet/machine-learning/automate-training-with-cli

# Usage data
if ($Env) {
    Set-EnvVar -Name 'MLDOTNET_CLI_TELEMETRY_OPTOUT' -Value 'True' -ShowLog:$ShowLog
}

# mssql-cli
# https://github.com/dbcli/mssql-cli

# Usage data
if ($Env) {
    Set-EnvVar -Name 'MSSQL_CLI_TELEMETRY_OPTOUT' -Value 'True' -ShowLog:$ShowLog
}

# .NET Core SDK
# https://docs.microsoft.com/en-us/dotnet/core/tools/index

# Usage data
if ($Env) {
    Set-EnvVar -Name 'DOTNET_CLI_TELEMETRY_OPTOUT' -Value 'true' -ShowLog:$ShowLog
}

# Next.js
# https://nextjs.org

# Usage data
if ($Env) {
    Set-EnvVar -Name 'NEXT_TELEMETRY_DISABLED' -Value '1' -ShowLog:$ShowLog
}

# NocoDB
# https://www.nocodb.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'NC_DISABLE_TELE' -Value '1' -ShowLog:$ShowLog
}

# NocoDB
# https://www.nocodb.com/

# Sentry error reports
if ($Env) {
    Set-EnvVar -Name 'NC_DISABLE_ERR_REPORTS' -Value 'true' -ShowLog:$ShowLog
}

# Nuxt
# https://nuxt.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'NUXT_TELEMETRY_DISABLED' -Value '1' -ShowLog:$ShowLog
}

# Nuxt
# https://nuxt.com/

# Usage data (Nuxt 2 CLI)
# https://nuxt.com/docs/2.x/api/configuration/configuration-telemetry
if ($Exec) {
    if (Test-InPath 'nuxt' 'nuxi' -ShowLog:$ShowLog) {
        if (Test-InPath 'npx' -ShowLog:$ShowLog) {
            Invoke-ShellCommand -Command 'npx' -Arguments @('nuxt', 'telemetry', 'disable', '--global') -ShowLog:$ShowLog
        }
    }
}

# One Codex API - Python Client Library and CLI
# https://www.onecodex.com/

# Error reports
if ($Env) {
    Set-EnvVar -Name 'ONE_CODEX_NO_TELEMETRY' -Value 'True' -ShowLog:$ShowLog
}

# Ory
# https://www.ory.sh/

# Usage data (startup identification remains)
if ($Env) {
    Set-EnvVar -Name 'SQA_OPT_OUT' -Value 'true' -ShowLog:$ShowLog
}

# Oryx
# https://github.com/microsoft/Oryx

# Usage data
if ($Env) {
    Set-EnvVar -Name 'ORYX_DISABLE_TELEMETRY' -Value 'true' -ShowLog:$ShowLog
}

# Lightstep OpenTelemetry Node Launcher (deprecated)
# https://github.com/lightstep/otel-launcher-node/

# Host metrics export
# https://github.com/lightstep/otel-launcher-node/blob/main/README.md
if ($Env) {
    Set-EnvVar -Name 'LS_METRICS_HOST_ENABLED' -Value '0' -ShowLog:$ShowLog
}

# Pants
# https://www.pantsbuild.org/

# Usage data
# https://www.pantsbuild.org/2.32/reference/subsystems/anonymous-telemetry
if ($Env) {
    Set-EnvVar -Name 'PANTS_ANONYMOUS_TELEMETRY_ENABLED' -Value 'false' -ShowLog:$ShowLog
}

# Microsoft Power Platform CLI
# https://learn.microsoft.com/en-us/power-platform/developer/cli/introduction

# Usage data
if ($Env) {
    Set-EnvVar -Name 'PP_TOOLS_TELEMETRY_OPTOUT' -Value '1' -ShowLog:$ShowLog
}

# Prisma 8
# https://www.prisma.io/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'PRISMA_DISABLE_TELEMETRY' -Value '1' -ShowLog:$ShowLog
}

# Prisma 6–7
# https://www.prisma.io/

# Usage data (Prisma 6)
# https://www.prisma.io/docs/orm/v6/tools/prisma-cli
if ($Env) {
    Set-EnvVar -Name 'CHECKPOINT_DISABLE' -Value '1' -ShowLog:$ShowLog
}

# projector-cli
# https://github.com/projector-cli/projector-cli

# CLI error reports
if ($Env) {
    Set-EnvVar -Name 'TELEMETRY_ENABLED' -Value '0' -ShowLog:$ShowLog
}

# PROSE Code Accelerator SDK
# https://www.microsoft.com/en-us/research/group/prose/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'PROSE_TELEMETRY_OPTOUT' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# Rasa Open Source 3.x
# https://rasa.com/

# Usage data
# https://legacy-docs-oss.rasa.com/docs/rasa/telemetry/telemetry/
if ($Env) {
    Set-EnvVar -Name 'RASA_TELEMETRY_ENABLED' -Value 'false' -ShowLog:$ShowLog
}

# Rasa Pro
# https://rasa.com/

# Usage data
# https://rasa.com/docs/reference/telemetry
if ($Env) {
    Set-EnvVar -Name 'RASA_TELEMETRY_ENABLED' -Value 'false' -ShowLog:$ShowLog
}

# ReportPortal (JS client)
# https://github.com/reportportal/client-javascript

# Usage data
if ($Env) {
    Set-EnvVar -Name 'REPORTPORTAL_CLIENT_JS_NO_ANALYTICS' -Value 'true' -ShowLog:$ShowLog
}

# ReportPortal Pytest plugin
# https://github.com/reportportal/agent-python-pytest

# Google Analytics launch metadata
# https://github.com/reportportal/client-Python/blob/master/reportportal_client/client.py#L745-L746
if ($Env) {
    Set-EnvVar -Name 'AGENT_NO_ANALYTICS' -Value '1' -ShowLog:$ShowLog
}

# RESTler
# https://github.com/microsoft/restler-fuzzer

# Usage data
# https://github.com/microsoft/restler-fuzzer/blob/main/docs/user-guide/Telemetry.md
if ($Env) {
    Set-EnvVar -Name 'RESTLER_TELEMETRY_OPTOUT' -Value '1' -ShowLog:$ShowLog
}

# Rockset CLI
# https://rockset.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'ROCKSET_CLI_TELEMETRY_OPTOUT' -Value '1' -ShowLog:$ShowLog
}

# Testim Root Cause
# https://github.com/testimio/root-cause

# Usage data
if ($Env) {
    Set-EnvVar -Name 'SUGGESTIONS_OPT_OUT' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# Rover CLI
# https://www.apollographql.com/docs/rover/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'APOLLO_TELEMETRY_DISABLED' -Value '1' -ShowLog:$ShowLog
}

# Salto CLI
# https://www.salto.io/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'SALTO_TELEMETRY_DISABLE' -Value '1' -ShowLog:$ShowLog
}

# Serverless Framework 3 and earlier
# https://www.serverless.com/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'SLS_TELEMETRY_DISABLED' -Value '1' -ShowLog:$ShowLog
}

# Serverless Framework 3 and earlier
# https://www.serverless.com/

# Usage data (alternate environment variable)
# https://github.com/serverless/serverless/blob/18d4d69eb3b1220814ab031690b6ef899280a93a/lib/utils/telemetry/are-disabled.js#L5-L9
if ($Env) {
    Set-EnvVar -Name 'SLS_TRACKING_DISABLED' -Value '1' -ShowLog:$ShowLog
}

# Salesforce CLI (sf)
# https://github.com/forcedotcom/cli

# Usage and error telemetry
if ($Env) {
    Set-EnvVar -Name 'SF_DISABLE_TELEMETRY' -Value 'true' -ShowLog:$ShowLog
}

# Salesforce DX CLI (legacy sfdx)
# https://github.com/forcedotcom/cli

# Usage data (legacy sfdx CLI)
if ($Env) {
    Set-EnvVar -Name 'SFDX_DISABLE_TELEMETRY' -Value 'true' -ShowLog:$ShowLog
}

# SKU
# https://github.com/seek-oss/sku

# Usage data
if ($Env) {
    Set-EnvVar -Name 'SKU_TELEMETRY' -Value 'false' -ShowLog:$ShowLog
}

# Strapi
# https://strapi.io/

# Usage data
# https://docs.strapi.io/cms/usage-information
if ($Env) {
    Set-EnvVar -Name 'STRAPI_TELEMETRY_DISABLED' -Value 'true' -ShowLog:$ShowLog
}

# Strapi
# https://strapi.io/

# Update notifications (Strapi v4 and earlier)
# https://docs-v5.strapi.io/cms/migration/v4-to-v5/breaking-changes/removed-support-for-some-env-options
if ($Env) {
    Set-EnvVar -Name 'STRAPI_DISABLE_UPDATE_NOTIFICATION' -Value 'true' -ShowLog:$ShowLog
}

# Tuist
# https://tuist.io/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'TUIST_STATS_OPT_OUT' -Value '1' -ShowLog:$ShowLog
}

# TYPO3
# https://typo3.org/

# Core updater (classic installations)
# https://docs.typo3.org/m/typo3/reference-coreapi/13.4/en-us/Administration/Upgrade/Legacy/Index.html
if ($Env) {
    Set-EnvVar -Name 'TYPO3_DISABLE_CORE_UPDATER' -Value '1' -ShowLog:$ShowLog
}

# TYPO3
# https://typo3.org/

# Core updater (Apache compatibility)
# https://forge.typo3.org/issues/53188
if ($Env) {
    Set-EnvVar -Name 'REDIRECT_TYPO3_DISABLE_CORE_UPDATER' -Value '1' -ShowLog:$ShowLog
}

# vstest
# https://github.com/microsoft/vstest/

# Usage data
# https://github.com/microsoft/vstest/blob/main/src/vstest.console/TestPlatformHelpers/TestRequestManager.cs
if ($Env) {
    Set-EnvVar -Name 'VSTEST_TELEMETRY_OPTEDIN' -Value '0' -ShowLog:$ShowLog
}

# VueDX
# https://github.com/znck/vue-developer-experience

# Usage data
if ($Env) {
    Set-EnvVar -Name 'VUEDX_TELEMETRY' -Value 'off' -ShowLog:$ShowLog
}

# WAPM CLI (historical alpha)
# https://wasmer.io/

# Sentry error logging
# https://github.com/wasmerio/old-docs.wasmer.io/blob/master/ecosystem/wapm/cli.md
if ($Exec) {
    if (Test-InPath 'wapm' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'wapm' -Arguments @('config', 'set', 'telemetry.enabled', 'false') -ShowLog:$ShowLog
    }
}

# webhint
# https://webhint.io/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'HINT_TELEMETRY' -Value 'off' -ShowLog:$ShowLog
}

# Webiny 5
# https://www.webiny.com/

# Usage data
if ($Exec) {
    if (Test-InPath 'webiny' -ShowLog:$ShowLog) {
        if (Test-InPath 'yarn' -ShowLog:$ShowLog) {
            Invoke-ShellCommand -Command 'yarn' -Arguments @('webiny', 'disable-telemetry') -ShowLog:$ShowLog
        }
    }
}

# Webiny (before v5)
# https://www.webiny.com/

# Usage data (legacy frontend)
# https://raw.githubusercontent.com/webiny/webiny-js/0240c2000d1743160c601ae4ce40dd2f949d4d07/packages/telemetry/react.js
if ($Env) {
    Set-EnvVar -Name 'REACT_APP_WEBINY_TELEMETRY' -Value 'false' -ShowLog:$ShowLog
}

# Webiny (before v5)
# https://www.webiny.com/

# Usage data (legacy CLI)
# https://unpkg.com/@webiny/cli@3.2.0/cli.js
if ($Exec) {
    if (Test-InPath 'webiny' -ShowLog:$ShowLog) {
        if (Test-InPath 'yarn' -ShowLog:$ShowLog) {
            Invoke-ShellCommand -Command 'yarn' -Arguments @('webiny', 'disable-tracking') -ShowLog:$ShowLog
        }
    }
}

# Yarn 2
# https://yarnpkg.com/

# Usage data
# https://yarnpkg.com/advanced/telemetry
if ($Env) {
    Set-EnvVar -Name 'YARN_ENABLE_TELEMETRY' -Value '0' -ShowLog:$ShowLog
}

# AutomatedLab
# https://github.com/AutomatedLab/AutomatedLab

# Usage data
if ($Env) {
    Set-EnvVar -Name 'AUTOMATEDLAB_TELEMETRY_OPTIN' -Value '0' -ShowLog:$ShowLog
}

# AutomatedLab (legacy)
# https://github.com/AutomatedLab/AutomatedLab

# Usage data
if ($Env) {
    Set-EnvVar -Name 'AUTOMATEDLAB_TELEMETRY_OPTOUT' -Value '1' -ShowLog:$ShowLog
}

# AutoSPInstaller Online
# https://github.com/IvanJosipovic/AutoSPInstallerOnline

# Usage data
# https://github.com/IvanJosipovic/AutoSPInstallerOnline/blob/3b4d0e3a7220632a00e36194ce540b8b34e9ed18/AutoSPInstaller.Core/Startup.cs#L36
if ($Env) {
    Set-EnvVar -Name 'DisableTelemetry' -Value 'True' -ShowLog:$ShowLog
}

# Batect (before 0.85.0)
# https://www.batect.dev/

# Usage data (before v0.85.0)
if ($Env) {
    Set-EnvVar -Name 'BATECT_ENABLE_TELEMETRY' -Value 'false' -ShowLog:$ShowLog
}

# Chef Workstation
# https://docs.chef.io/workstation/

# Usage data
# https://docs.chef.io/workstation/25/privacy/#opting-out
if ($Env) {
    Set-EnvVar -Name 'CHEF_TELEMETRY_OPT_OUT' -Value '1' -ShowLog:$ShowLog
}

# Consul
# https://www.consul.io/

# Update check
# https://developer.hashicorp.com/consul/docs/reference/agent/configuration-file/general#disable_update_check
if ($Env) {
    Set-EnvVar -Name 'CHECKPOINT_DISABLE' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# Dagger
# https://dagger.io/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'DO_NOT_TRACK' -Value '1' -ShowLog:$ShowLog
}

# decK
# https://github.com/Kong/deck

# Usage data
if ($Env) {
    Set-EnvVar -Name 'DECK_ANALYTICS' -Value 'off' -ShowLog:$ShowLog
}

# Earthly
# https://earthly.dev/

# Usage data
# https://github.com/earthly/earthly/blob/main/CHANGELOG.md#v0518---2021-07-08
if ($Env) {
    Set-EnvVar -Name 'EARTHLY_DISABLE_ANALYTICS' -Value '1' -ShowLog:$ShowLog
}

# F5 BIG-IP Terraform provider
# https://registry.terraform.io/providers/F5Networks/bigip/latest/docs

# Usage data
if ($Env) {
    Set-EnvVar -Name 'TEEM_DISABLE' -Value 'true' -ShowLog:$ShowLog
}

# F5 CLI
# https://clouddocs.f5.com/sdk/f5-cli/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'F5_ALLOW_TELEMETRY' -Value 'false' -ShowLog:$ShowLog
}

# Infracost
# https://www.infracost.io/

# Usage data
# https://www.infracost.io/docs/integrations/environment_variables/#infracost_self_hosted_telemetry
if ($Env) {
    Set-EnvVar -Name 'INFRACOST_SELF_HOSTED_TELEMETRY' -Value 'false' -ShowLog:$ShowLog
}

# Infracost
# https://www.infracost.io/

# Update check
# https://www.infracost.io/docs/integrations/environment_variables/#infracost_skip_update_check
if ($Env) {
    Set-EnvVar -Name 'INFRACOST_SKIP_UPDATE_CHECK' -Value 'true' -ShowLog:$ShowLog
}

# KICS
# https://kics.io/

# Crash reporting
# https://github.com/Checkmarx/kics/issues/3876
if ($Env) {
    Set-EnvVar -Name 'DISABLE_CRASH_REPORT' -Value '0' -ShowLog:$ShowLog
}

# KICS
# https://kics.io/

# Usage data (legacy versions)
# https://github.com/Checkmarx/kics/issues/3876
if ($Env) {
    Set-EnvVar -Name 'KICS_COLLECT_TELEMETRY' -Value '0' -ShowLog:$ShowLog
}

# kPow
# https://kpow.io/

# Usage data
# https://docs.factorhouse.io/reference/data-collection
if ($Env) {
    Set-EnvVar -Name 'ALLOW_UI_ANALYTICS' -Value 'false' -ShowLog:$ShowLog
}

# kubeapt
# https://github.com/twosson/kubeapt

# Usage data
if ($Env) {
    Set-EnvVar -Name 'DASH_DISABLE_TELEMETRY' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# MSLab
# https://github.com/microsoft/MSLab

# Usage data
if ($Env) {
    Set-EnvVar -Name 'MSLAB_TELEMETRY_LEVEL' -Value 'None' -ShowLog:$ShowLog
}

# Nuke
# https://nuke.build/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'NUKE_TELEMETRY_OPTOUT' -Value '1' -ShowLog:$ShowLog
}

# Packer
# https://www.packer.io/

# Update check
if ($Env) {
    Set-EnvVar -Name 'CHECKPOINT_DISABLE' -Value '1' -ShowLog:$ShowLog
}

# PnP PowerShell
# https://pnp.github.io/powershell/

# Update check
# https://pnp.github.io/powershell/articles/updatenotifications.html
if ($Env) {
    Set-EnvVar -Name 'PNPPOWERSHELL_UPDATECHECK' -Value 'false' -ShowLog:$ShowLog
}

# PnP PowerShell (before v3.4.2)
# https://pnp.github.io/powershell/

# Usage data
# https://pnp.github.io/powershell/articles/telemetry.html
if ($Env) {
    Set-EnvVar -Name 'PNPPOWERSHELL_DISABLETELEMETRY' -Value 'true' -ShowLog:$ShowLog
}

# Pulumi
# https://www.pulumi.com/

# Update check
if ($Env) {
    Set-EnvVar -Name 'PULUMI_SKIP_UPDATE_CHECK' -Value 'true' -ShowLog:$ShowLog
}

# Azure Service Fabric CLI
# https://docs.microsoft.com/en-us/azure/service-fabric/service-fabric-sfctl

# Usage data
if ($Exec) {
    if (Test-InPath 'sfctl' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'sfctl' -Arguments @('settings', 'telemetry', 'set_telemetry', '--off') -ShowLog:$ShowLog
    }
}

# Skaffold
# https://skaffold.dev/

# Usage data
if ($Exec) {
    if (Test-InPath 'skaffold' -ShowLog:$ShowLog) {
        Invoke-ShellCommand -Command 'skaffold' -Arguments @('config', 'set', '--global', 'collect-metrics', 'false') -ShowLog:$ShowLog
    }
}

# Telepresence
# https://www.telepresence.io/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'SCOUT_DISABLE' -Value '1' -ShowLog:$ShowLog
}

# Terraform
# https://www.terraform.io/

# Update check
# https://www.terraform.io/docs/commands/index.html#disable_checkpoint
if ($Env) {
    Set-EnvVar -Name 'CHECKPOINT_DISABLE' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# Terraform Provider for Azure
# https://registry.terraform.io/providers/hashicorp/azurerm/latest

# Usage data
# https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs#disable_terraform_partner_id
if ($Env) {
    Set-EnvVar -Name 'ARM_DISABLE_TERRAFORM_PARTNER_ID' -Value 'true' -ShowLog:$ShowLog
}

# CDK for Terraform (archived)
# https://github.com/hashicorp/terraform-cdk

# Usage data
# https://docs.hashicorp.com/terraform/cdktf/telemetry
if ($Env) {
    Set-EnvVar -Name 'CHECKPOINT_DISABLE' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# Vagrant
# https://www.vagrantup.com/

# Vagrant update check
# https://www.vagrantup.com/docs/other/environmental-variables#vagrant_checkpoint_disable
if ($Env) {
    Set-EnvVar -Name 'VAGRANT_CHECKPOINT_DISABLE' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# Vagrant
# https://www.vagrantup.com/

# Vagrant box update check
# https://www.vagrantup.com/docs/other/environmental-variables#vagrant_box_update_check_disable
if ($Env) {
    Set-EnvVar -Name 'VAGRANT_BOX_UPDATE_CHECK_DISABLE' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}

# Weave Net
# https://github.com/weaveworks/weave

# Update check (before v2.8.2)
# https://aventer-ug.github.io/weave/install/installing-weave
if ($Env) {
    Set-EnvVar -Name 'CHECKPOINT_DISABLE' -Value '1' -ShowLog:$ShowLog
}

# werf
# https://werf.io/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'WERF_TELEMETRY' -Value '0' -ShowLog:$ShowLog
}

# WKSctl
# https://github.com/weaveworks/wksctl

# Update check
if ($Env) {
    Set-EnvVar -Name 'CHECKPOINT_DISABLE' -Value '1' -ShowLog:$ShowLog
}

# AccessMap
# https://www.accessmap.io/

# Usage data
if ($Env) {
    Set-EnvVar -Name 'ANALYTICS' -Value 'no' -ShowLog:$ShowLog
}

# Oh My Zsh
# https://ohmyz.sh/

# Update checks (legacy environment override)
if ($Env) {
    Set-EnvVar -Name 'DISABLE_AUTO_UPDATE' -Value 'true' -ShowLog:$ShowLog
}

# PowerShell Core
# https://github.com/powershell/powershell

# Usage data
# https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_telemetry?view=powershell-7.6
if ($Env) {
    Set-EnvVar -Name 'POWERSHELL_TELEMETRY_OPTOUT' -Value '1' -ShowLog:$ShowLog
}

# PowerShell Core
# https://github.com/powershell/powershell

# Update check
# https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_update_notifications?view=powershell-7.6
if ($Env) {
    Set-EnvVar -Name 'POWERSHELL_UPDATECHECK' -Value 'Off' -ShowLog:$ShowLog
}

# Azure Application Insights (VSCode)
# https://marketplace.visualstudio.com/items?itemName=VisualStudioOnlineApplicationInsights.application-insights

# Usage data
if ($Env) {
    Set-EnvVar -Name 'AITOOLSVSCODE_DISABLETELEMETRY' -Value 'ANY_VALUE' -ShowLog:$ShowLog
}
