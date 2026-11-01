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

## Telemetry channels

Below is automatically generated list of known telemetry channels for various applications.

Total count: **163**

- [Applications](#applications)
  - [Atom](#atom)
  - [Brave](#brave)
  - [Canvas LMS](#canvas-lms)
  - [Eternal Terminal](#eternal-terminal)
  - [Firefox](#firefox)
  - [Homebrew](#homebrew)
  - [Lens](#lens)
  - [LYNX VFX](#lynx-vfx)
  - [Microsoft 365 Apps for enterprise](#microsoft-365-apps-for-enterprise)
  - [Windows Calculator](#windows-calculator)
  - [Quickwit 0.6](#quickwit-06)
  - [Ubiquiti UISP Management System](#ubiquiti-uisp-management-system)
  - [Visual Studio Code](#visual-studio-code)
  - [Windows Terminal](#windows-terminal)
  - [winget](#winget)
- [Cloud](#cloud)
  - [Automagica](#automagica)
  - [AWS SAM CLI](#aws-sam-cli)
  - [Azure CLI](#azure-cli)
  - [Google Cloud SDK](#google-cloud-sdk)
  - [Hookdeck CLI v2](#hookdeck-cli-v2)
  - [Hookdeck CLI (before v2)](#hookdeck-cli-before-v2)
  - [Netdata](#netdata)
  - [Netlify CLI](#netlify-cli)
  - [Scaleway CLI (v2)](#scaleway-cli-v2)
  - [Stripe CLI](#stripe-cli)
  - [Tilt](#tilt)
- [Communications](#communications)
  - [Mattermost Server](#mattermost-server)
- [Database](#database)
  - [Aerospike](#aerospike)
  - [Feast](#feast)
  - [Feast 0.10](#feast-010)
  - [InfluxDB 2](#influxdb-2)
  - [InfluxDB 3 Core and Enterprise](#influxdb-3-core-and-enterprise)
  - [Materialize](#materialize)
  - [Meltano](#meltano)
  - [Quilt](#quilt)
  - [TimescaleDB](#timescaledb)
- [Development](#development)
  - [aliBuild](#alibuild)
  - [Angular](#angular)
  - [Appc Daemon](#appc-daemon)
  - [App Center CLI](#app-center-cli)
  - [Arduino CLI](#arduino-cli)
  - [AWS Amplify CLI (Gen 1)](#aws-amplify-cli-gen-1)
  - [Bot Framework CLI](#bot-framework-cli)
  - [BuildBuddy](#buildbuddy)
  - [Capacitor](#capacitor)
  - [Carbon Design System](#carbon-design-system)
  - [choosenim](#choosenim)
  - [CocoaPods](#cocoapods)
  - [code-server](#code-server)
  - [Apache Cordova CLI](#apache-cordova-cli)
  - [Cube.js](#cubejs)
  - [Dagster](#dagster)
  - [Docker Desktop](#docker-desktop)
  - [.NET Interactive](#net-interactive)
  - [dotnet-svcutil](#dotnet-svcutil)
  - [DVC](#dvc)
  - [Ember CLI](#ember-cli)
  - [Fastlane](#fastlane)
  - [Flagsmith API (historical self-hosted)](#flagsmith-api-historical-self-hosted)
  - [Flutter](#flutter)
  - [Gatsby](#gatsby)
  - [Go](#go)
  - [Hasura GraphQL engine](#hasura-graphql-engine)
  - [Humbug](#humbug)
  - [ImageGear](#imagegear)
  - [Ionic CLI](#ionic-cli)
  - [Local WP](#local-wp)
  - [MeiliSearch](#meilisearch)
  - [ML.NET CLI](#mlnet-cli)
  - [mssql-cli](#mssql-cli)
  - [.NET Core SDK](#net-core-sdk)
  - [Next.js](#nextjs)
  - [NocoDB](#nocodb)
  - [Nuxt](#nuxt)
  - [One Codex API - Python Client Library and CLI](#one-codex-api---python-client-library-and-cli)
  - [Ory](#ory)
  - [Oryx](#oryx)
  - [Lightstep OpenTelemetry Node Launcher (deprecated)](#lightstep-opentelemetry-node-launcher-deprecated)
  - [Pants](#pants)
  - [Microsoft Power Platform CLI](#microsoft-power-platform-cli)
  - [Prisma 8](#prisma-8)
  - [Prisma 6–7](#prisma-67)
  - [projector-cli](#projector-cli)
  - [PROSE Code Accelerator SDK](#prose-code-accelerator-sdk)
  - [pytket](#pytket)
  - [REST API Fuzz Testing (RAFT, archived)](#rest-api-fuzz-testing-raft-archived)
  - [Rasa Open Source 3.x](#rasa-open-source-3x)
  - [Rasa Pro](#rasa-pro)
  - [react-admin](#react-admin)
  - [React Native for Windows + macOS](#react-native-for-windows--macos)
  - [ReportPortal (JS client)](#reportportal-js-client)
  - [ReportPortal Pytest plugin](#reportportal-pytest-plugin)
  - [RESTler](#restler)
  - [Rockset CLI](#rockset-cli)
  - [Testim Root Cause](#testim-root-cause)
  - [Rover CLI](#rover-cli)
  - [Salto CLI](#salto-cli)
  - [Serverless Framework 4](#serverless-framework-4)
  - [Serverless Framework 3 and earlier](#serverless-framework-3-and-earlier)
  - [Salesforce CLI (sf)](#salesforce-cli-sf)
  - [Salesforce DX CLI (legacy sfdx)](#salesforce-dx-cli-legacy-sfdx)
  - [SKU](#sku)
  - [Stencil](#stencil)
  - [Strapi](#strapi)
  - [Tuist](#tuist)
  - [TYPO3](#typo3)
  - [vstest](#vstest)
  - [VueDX](#vuedx)
  - [WAPM CLI (historical alpha)](#wapm-cli-historical-alpha)
  - [Warp](#warp)
  - [webhint](#webhint)
  - [Webiny 5](#webiny-5)
  - [Webiny (before v5)](#webiny-before-v5)
  - [Yarn 2](#yarn-2)
- [DevOps](#devops)
  - [AutomatedLab](#automatedlab)
  - [AutomatedLab (legacy)](#automatedlab-legacy)
  - [AutoSPInstaller Online](#autospinstaller-online)
  - [Batect](#batect)
  - [Batect (before 0.85.0)](#batect-before-0850)
  - [Chef Automate](#chef-automate)
  - [Chef Workstation](#chef-workstation)
  - [Consul](#consul)
  - [Dagger](#dagger)
  - [decK](#deck)
  - [Earthly](#earthly)
  - [F5 BIG-IP Terraform provider](#f5-big-ip-terraform-provider)
  - [F5 CLI](#f5-cli)
  - [Infracost](#infracost)
  - [k0s](#k0s)
  - [KICS](#kics)
  - [kPow](#kpow)
  - [kubeapt](#kubeapt)
  - [MSLab](#mslab)
  - [Nuke](#nuke)
  - [OpenVZ](#openvz)
  - [Packer](#packer)
  - [PnP PowerShell](#pnp-powershell)
  - [PnP PowerShell (before v3.4.2)](#pnp-powershell-before-v342)
  - [Pulumi](#pulumi)
  - [Azure Service Fabric CLI](#azure-service-fabric-cli)
  - [Skaffold](#skaffold)
  - [Telepresence](#telepresence)
  - [Terraform](#terraform)
  - [Terraform Provider for Azure](#terraform-provider-for-azure)
  - [CDK for Terraform (archived)](#cdk-for-terraform-archived)
  - [Vagrant](#vagrant)
  - [Weave Net](#weave-net)
  - [werf](#werf)
  - [WKSctl](#wksctl)
- [Drivers](#drivers)
  - [NVIDIA drivers](#nvidia-drivers)
- [Operating systems](#operating-systems)
  - [Windows 10](#windows-10)
- [Other](#other)
  - [AccessMap](#accessmap)
- [Shells](#shells)
  - [Oh My Zsh](#oh-my-zsh)
  - [PowerShell Core](#powershell-core)
- [VSCode extension](#vscode-extension)
  - [Azure Application Insights (VSCode)](#azure-application-insights-vscode)
  - [docs-yaml (VSCode)](#docs-yaml-vscode)
  - [ESP-IDF (VSCode)](#esp-idf-vscode)
  - [JavaScript debugger (VSCode)](#javascript-debugger-vscode)
  - [Julia (VSCode)](#julia-vscode)
  - [PrintCode (VSCode)](#printcode-vscode)
  - [REST Client (VSCode)](#rest-client-vscode)
  - [Serverless IDE (VSCode)](#serverless-ide-vscode)
  - [Terminal (VSCode)](#terminal-vscode)

## Applications

### [Atom](https://atom.io)

> Help improve Atom by sending usage statistics, exceptions and deprecations to the team.

- [Telemetry details](https://github.com/atom/metrics)
- [Privacy policy](https://help.github.com/articles/github-privacy-policy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> The user's decision is stored at core.telemetryConsent. The three possible values are `undecided`, `no` and `limited`. The intent is that consent is given if and only if limited is chosen.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (plaintext)

###### Scope: 👤 User

| OS      | Path                              |
| ------- | --------------------------------- |
| Linux   | `$HOME/.atom/init.coffee`         |
| macOS   | `$HOME/.atom/init.coffee`         |
| Windows | `%USERPROFILE%\.atom\init.coffee` |

###### Content

```none
atom.config.set('core.telemetryConsent', 'no')
```

#### Update check

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> "Automatically Update" is enabled by default in Core Settings of the Settings View, which will allow Atom to check for updates automatically.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (plaintext)

###### Scope: 👤 User

| OS      | Path                              |
| ------- | --------------------------------- |
| Linux   | `$HOME/.atom/init.coffee`         |
| macOS   | `$HOME/.atom/init.coffee`         |
| Windows | `%USERPROFILE%\.atom\init.coffee` |

###### Content

```none
atom.config.set('core.automaticallyUpdate', 'false')
```

### [Brave](https://brave.com/)

> Brave Browser offers separate privacy-preserving product analytics, daily usage ping and crash reporting settings.

- [Telemetry details](https://support.brave.app/hc/en-us/articles/38305898674957-How-do-I-hide-or-disable-features-in-Brave)
- [Privacy policy](https://brave.com/privacy/browser/)

List of known telemetry channels:

#### [Brave Search usage metrics](https://support.brave.com/hc/en-us/articles/4403568397837-Brave-Search-FAQ)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Usage data](https://support.brave.com/hc/en-us/articles/4403624081805-How-do-I-use-customize-Brave-Search-)

    > Sending anonymous usage metrics is optional and can be disabled in Search settings.

#### Browser crash reporting

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Crash reports](https://support.brave.app/hc/en-us/articles/38305898674957-How-do-I-hide-or-disable-features-in-Brave)

    > Enable or disable automatic crash reporting

#### Browser private product analytics (P3A)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable P3A](https://support.brave.app/hc/en-us/articles/38305898674957-How-do-I-hide-or-disable-features-in-Brave)

    > In Brave Settings > Privacy and Security > Data Collection, turn off privacy-preserving product analytics.

#### Browser daily usage ping

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable daily usage ping](https://support.brave.app/hc/en-us/articles/38305898674957-How-do-I-hide-or-disable-features-in-Brave)

    > In Brave Settings > Privacy and Security > Data Collection, turn off daily usage ping.

### [Canvas LMS](https://github.com/instructure/canvas-lms)

> The software may collect information about you and your use of the software.

- [Privacy policy](https://www.instructure.com/canvas/privacy)

List of known telemetry channels:

#### [Usage data](https://github.com/instructure/canvas-lms/blob/master/lib/tasks/db_load_data.rake)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> To help our developers better serve you, Instructure would like to collect some usage data about your Canvas installation. The separate TELEMETRY_OPT_IN variable only controls whether setup input is hidden, not whether statistics are sent.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CANVAS_LMS_STATS_COLLECTION=opt_out
```

### [Eternal Terminal](https://github.com/MisterTea/EternalTerminal)

> Eternal Terminal can report errors and crashes through Datadog and Sentry.

- [Telemetry details](https://github.com/MisterTea/EternalTerminal/blob/master/README.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Crash data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
ET_NO_TELEMETRY=1
```

##### 2. Visit link(s) for more details

1. [Disable client error reporting](https://github.com/MisterTea/EternalTerminal/blob/master/README.md)

    > Start `et` with `--telemetry=false`.

2. [Disable server error reporting](https://github.com/MisterTea/EternalTerminal/blob/master/README.md)

    > Set `telemetry=false` in `/etc/et.cfg` for the server.

### [Firefox](https://www.mozilla.org/firefox/)

> Telemetry collects information about your Firefox browsing experience to improve Firefox features, browser performance and stability.

- [Telemetry details](https://wiki.allizom.org/Telemetry/FAQ)
- [Privacy policy](https://www.mozilla.org/privacy/firefox/)

List of known telemetry channels:

#### [Enable policies (macOS)](https://github.com/mozilla/policy-templates/tree/master/mac)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ❌            |

> Enable Firefox policies so the telemetry can be configured.

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 💻 Machine

| OS    | Command                                                                                        |
| ----- | ---------------------------------------------------------------------------------------------- |
| macOS | `defaults write /Library/Preferences/org.mozilla.firefox EnterprisePoliciesEnabled -bool TRUE` |

#### [Usage data](https://github.com/mozilla/policy-templates/blob/master/README.md)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Examples of the kind of data Telemetry sends to Mozilla includes start-up time, time between cycle collector runs, memory heap used, whether hardware graphics acceleration or Java is enabled, and more.
Telemetry does not collect any bookmarks or passwords. It may collect anonymized site visit information in some circumstances, such as when a secure browsing connection fails to connect, or for some experiments.

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 💻 Machine

| OS    | Command                                                                               |
| ----- | ------------------------------------------------------------------------------------- |
| macOS | `defaults write /Library/Preferences/org.mozilla.firefox DisableTelemetry -bool TRUE` |

##### 2. Edit config file (JSON)

###### Scope: 💻 Machine

| OS      | Path                                                                      |
| ------- | ------------------------------------------------------------------------- |
| Linux   | `distribution/policies.json`                                              |
| macOS   | `/Applications/Firefox.app/Contents/Resources/distribution/policies.json` |
| Windows | `distribution\policies.json`                                              |

###### Content

```json
{
  "policies": {
    "DisableTelemetry": true
  }
}
```

##### 3. Set registry key

###### Scope: 💻 Machine

- Path: `HKEY_LOCAL_MACHINE\Software\Policies\Mozilla\Firefox\DisableTelemetry`
- Type: `REG_DWORD`
- Value: `1`

Example:

```shell
reg add HKEY_LOCAL_MACHINE\Software\Policies\Mozilla\Firefox /v DisableTelemetry /d 1 /t REG_DWORD /f
```
###### Scope: 👤 User

- Path: `HKEY_CURRENT_USER\Software\Policies\Mozilla\Firefox\DisableTelemetry`
- Type: `REG_DWORD`
- Value: `1`

Example:

```shell
reg add HKEY_CURRENT_USER\Software\Policies\Mozilla\Firefox /v DisableTelemetry /d 1 /t REG_DWORD /f
```
### [Homebrew](https://brew.sh)

> Homebrew has begun gathering anonymous aggregate user behaviour analytics and reporting these to Google Analytics.

- [Telemetry details](https://docs.brew.sh/Analytics)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
HOMEBREW_NO_ANALYTICS=1
```

##### 2. Run command

###### Scope: 👤 User

```shell
brew analytics off
```

#### [Usage data (alternate environment variable)](https://github.com/Homebrew/brew/blob/6ad92949e910041416d84a53966ec46b873e069f/Library/Homebrew/utils/analytics.sh#L38)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
HOMEBREW_NO_ANALYTICS_THIS_RUN=1
```

#### [Update check](https://docs.brew.sh/Manpage)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> By default,`brew` command will try to fetch newest version of Homebrew and all formulae from GitHub.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
HOMEBREW_NO_AUTO_UPDATE=1
```

### [Lens](https://lenshq.io/)

> Lens collects telemetry data, which is used to help us understand how to improve the product. For example, this usage data helps us to debug issues and to prioritize new features.

- [Telemetry details](https://docs.lenshq.io/k8slens/using-lens/preferences/)
- [Privacy policy](https://lenshq.io/legal/lens-privacy-policy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable usage data reporting](https://docs.lenshq.io/k8slens/using-lens/preferences/)

    > In Lens Preferences, disable Telemetry and Usage Tracking.

#### Automatic error reports

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable automatic error reports](https://docs.lenshq.io/k8slens/using-lens/preferences/)

    > In Lens Preferences, turn off Automatic error reports.

### [LYNX VFX](https://github.com/LucaScheller/VFX-LYNX)

> When using LYNX, non personal data can be optionally collected via Google Analytics. This helps us get feedback and prioritize the development to give you the best possible version of our product in future releases.

- [Telemetry details](https://github.com/LucaScheller/VFX-LYNX#analytics)
- [Privacy policy](https://www.lucascheller.de/imprint-privacypolicy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
LYNX_ANALYTICS=0
```

##### 2. Edit config file (JSON)

###### Scope: 👤 User

| OS    | Path               |
| ----- | ------------------ |
| Linux | `/etc/LYNX.config` |

###### Content

```json
{
  "ANALYTICS": {
    "enabled": 0
  }
}
```

### [Microsoft 365 Apps for enterprise](https://www.microsoft.com/en-us/microsoft-365/enterprise)

> Microsoft is committed to providing you with the information and controls you need to make choices about how your data is collected and used when you’re using Microsoft 365 Apps for enterprise (previously named Office 365 ProPlus).

- [Telemetry details](https://learn.microsoft.com/en-us/microsoft-365-apps/privacy/manage-privacy-controls)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### [Diagnostic data](https://learn.microsoft.com/en-us/microsoft-365-apps/privacy/manage-privacy-controls)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Configure the level of client software diagnostic data sent by Office to Microsoft.

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

| OS    | Command                                                                                       |
| ----- | --------------------------------------------------------------------------------------------- |
| macOS | `defaults write com.microsoft.office DiagnosticDataTypePreference -string ZeroDiagnosticData` |

##### 2. Set registry key

###### Scope: 👤 User

- Path: `HKEY_CURRENT_USER\Software\Policies\Microsoft\office\common\clienttelemetry\SendTelemetry`
- Type: `REG_DWORD`
- Value: `3`

Example:

```shell
reg add HKEY_CURRENT_USER\Software\Policies\Microsoft\office\common\clienttelemetry /v SendTelemetry /d 3 /t REG_DWORD /f
```
### [Windows Calculator](https://github.com/Microsoft/calculator)

> This project collects usage data and sends it to Microsoft to help improve our products and services.

- [Telemetry details](https://github.com/microsoft/calculator#diagnostic-data)
- [Privacy policy](https://go.microsoft.com/fwlink/?LinkId=521839)

List of known telemetry channels:

#### Diagnostic data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Diagnostic data is disabled in development builds by default, and can be enabled with the SEND_DIAGNOSTICS build flag.

### [Quickwit 0.6](https://quickwit.io/)

> Quickwit 0.6 sends anonymous usage telemetry by default. The legacy telemetry crate has since been removed from newer Quickwit code.

- [Telemetry details](https://quickwit.io/docs/0.6.5/reference/cli#qw_disable_telemetry)
- Privacy policy: ❌

List of known telemetry channels:

#### [Usage data](https://quickwit.io/docs/0.6.5/reference/cli#qw_disable_telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
QW_DISABLE_TELEMETRY=1
```

### [Ubiquiti UISP Management System](https://help.ui.com/hc/en-us/categories/360003421733-UISP-Management-System)

> The UISP local controller collects certain telemetry and error information and reports it to Ubiquiti for the purpose of improving the product and the user experience.

- [Telemetry details](https://help.ui.com/hc/en-us/articles/360038387413-UISP-Telemetry-and-Error-Reporting)
- [Privacy policy](https://www.ui.com/legal/privacypolicy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Usage data | via web-ui](https://help.ui.com/hc/en-us/articles/360038387413-UISP-Telemetry-and-Error-Reporting#2)

    > Telemetry and error reporting for both Network and CRM modules can be disabled in `Settings → UISP`.

### [Visual Studio Code](https://code.visualstudio.com/)

> Visual Studio Code collects telemetry data, which is used to help understand how to improve the product.

- [Telemetry details](https://code.visualstudio.com/docs/configure/telemetry)
- [Privacy policy](https://go.microsoft.com/fwlink/?LinkID=528096)

List of known telemetry channels:

#### [Usage, error and crash telemetry](https://code.visualstudio.com/docs/configure/telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

> Set telemetry.telemetryLevel to off. Restart VS Code to fully disable crash reporting.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "telemetry.telemetryLevel": "off"
}
```

#### Usage data (legacy settings)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> VS Code collects usage data that helps to debug issues, such as slow start-up times, and to prioritize new features.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "telemetry.enableTelemetry": false
}
```

#### Crash data (legacy settings)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

> VS Code collects data about any crashes that occur and sends it to Microsoft to help improve our products and services.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "telemetry.enableCrashReporter": false
}
```

### [Windows Terminal](https://github.com/microsoft/terminal)

> The Windows Terminal client is instrumented to collect usage and diagnostic (error) data and sends it to Microsoft to help improve the product.

- [Telemetry details](https://github.com/microsoft/terminal/issues/5331)
- Privacy policy: ❌

List of known telemetry channels:

#### [Usage and Diagnostic data](https://learn.microsoft.com/en-us/windows/privacy/configure-windows-diagnostic-data-in-your-organization)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

> Windows Terminal follows Windows diagnostic-data settings. Selecting Required diagnostic data does not completely disable Windows diagnostics.

### [winget](https://github.com/microsoft/winget-cli)

> The winget.exe client is instrumented to collect usage and diagnostic (error) data and sends it to Microsoft to help improve the product.

- [Telemetry details](https://learn.microsoft.com/en-us/windows/package-manager/winget/settings)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### [Usage and Diagnostic data](https://learn.microsoft.com/en-us/windows/package-manager/winget/settings)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

> The WinGet client sends usage and diagnostic events. Set telemetry.disable to true in WinGet settings to prevent WinGet from writing telemetry events.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                                                           |
| ------- | ---------------------------------------------------------------------------------------------- |
| Windows | `%LOCALAPPDATA%\Packages\Microsoft.DesktopAppInstaller_8wekyb3d8bbwe\LocalState\settings.json` |

###### Content

```json
{
  "telemetry": {
    "disable": true
  }
}
```

##### 2. Visit link(s) for more details

1. [Edit settings for alternative WinGet installations](https://github.com/microsoft/winget-cli/blob/master/doc/Settings.md)

    > Run `winget settings` to locate the settings file. Non-packaged WinGet uses `%LOCALAPPDATA%\Microsoft\WinGet\Settings\settings.json`.

## Cloud

### [Automagica](https://automagica.com/)

> This allows us to collect information on the usage of certain Automagica functionalities in order for us to keep improving the software.

- [Telemetry details](https://telemetry.automagica.com/)
- [Privacy policy](https://automagica.com/privacy-policy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
AUTOMAGICA_NO_TELEMETRY=ANY_VALUE
```

### [AWS SAM CLI](https://aws.amazon.com/serverless/sam/)

> At AWS, we develop and launch services based on what we learn from interactions with customers. We use customer feedback to iterate on our product. Telemetry is additional information that helps us to better understand our customers’ needs, diagnose issues, and deliver features that improve the customer experience. The AWS SAM CLI collects telemetry, such as generic usage metrics, system and environment information, and errors.

- [Telemetry details](https://docs.aws.amazon.com/serverless-application-model/latest/developerguide/serverless-sam-telemetry.html)
- [Privacy policy](https://aws.amazon.com/compliance/data-privacy-faq/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
SAM_CLI_TELEMETRY=0
```

### [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/)

> Allow Microsoft to collect anonymous data on the usage of the CLI.

- [Telemetry details](https://learn.microsoft.com/en-us/cli/azure/azure-cli-configuration?view=azure-cli-latest)
- [Privacy policy](https://aka.ms/AzureCliLegal)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
AZURE_CORE_COLLECT_TELEMETRY=0
```

##### 2. Run command

###### Scope: 👤 User

```shell
az config set core.collect_telemetry=no
```

### [Google Cloud SDK](https://cloud.google.com/sdk)

> Unless you opt-in during Google Cloud SDK installation, Cloud SDK software does not collect usage statistics. You can help Google to prioritize Google Cloud SDK features and improvements by permitting Cloud SDK to send command-line command usage statistics to Google.

- [Telemetry details](https://docs.cloud.google.com/sdk/docs/usage-statistics)
- [Privacy policy](https://policies.google.com/privacy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CLOUDSDK_CORE_DISABLE_USAGE_REPORTING=true
```

##### 2. Run command

###### Scope: 👤 User

```shell
gcloud config set disable_usage_reporting true
```

### [Hookdeck CLI v2](https://hookdeck.com/)

> Hookdeck CLI v2 collects command usage patterns without event data or request payloads.

- [Telemetry details](https://hookdeck.com/blog/hookdeck-cli-v2)
- Privacy policy: ❌

List of known telemetry channels:

#### [Usage data](https://github.com/hookdeck/hookdeck-cli/blob/c117a4d8e4e1694138f534b1aaca678e303d5413/pkg/hookdeck/client.go#L311-L324)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
HOOKDECK_CLI_TELEMETRY_DISABLED=1
```

##### 2. Run command

###### Scope: 👤 User

```shell
hookdeck telemetry disabled
```

### [Hookdeck CLI (before v2)](https://hookdeck.com/)

> Historical Hookdeck CLI versions could include telemetry in client requests.

- [Telemetry details](https://github.com/hookdeck/hookdeck-cli/blob/8c2e18bfd5d413e1d2418c5a73d56791b3bfb513/pkg/hookdeck/client.go)
- [Privacy policy](https://hookdeck.com/terms)

List of known telemetry channels:

#### [Usage data (historical)](https://github.com/hookdeck/hookdeck-cli/blob/8c2e18bfd5d413e1d2418c5a73d56791b3bfb513/pkg/hookdeck/client.go)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
HOOKDECK_CLI_TELEMETRY_OPTOUT=ANY_VALUE
```

### [Netdata](https://www.netdata.cloud)

> By default, Netdata collects anonymous usage information from the open-source monitoring agent using the open-source product analytics platform [PostHog](https://github.com/PostHog/posthog). We self-host our PostHog instance, which means your data is never sent or processed by any third parties outside of the Netdata infrastructure.

- [Telemetry details](https://learn.netdata.cloud/docs/netdata-agent/anonymous-telemetry-events)
- [Privacy policy](https://www.netdata.cloud/privacy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DO_NOT_TRACK=1
```

##### 2. Visit link(s) for more details

1. [Usage data | using empty file](https://learn.netdata.cloud/docs/netdata-agent/anonymous-telemetry-events)

    > Create an empty file called `.opt-out-from-anonymous-statistics` in your Netdata configuration directory (usually `/etc/netdata`).

2. [Usage data | using installer option](https://learn.netdata.cloud/docs/netdata-agent/anonymous-telemetry-events)

    > Pass the option `--disable-telemetry` to any of the installer scripts in the [installation docs](https://learn.netdata.cloud/docs/agent/packaging/installer).

### [Netlify CLI](https://netlify.com)

> By default, Netlify collects data on usage of Netlify CLI commands. We do this to improve the reliability and performance of Netlify CLI, and to help drive new features and improvements.

- [Telemetry details](https://cli.netlify.com/#telemetry)
- [Privacy policy](https://www.netlify.com/privacy/)

List of known telemetry channels:

#### Usage and error telemetry

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
NETLIFY_TELEMETRY_DISABLED=1
```

##### 2. Run command

###### Scope: 👤 User

```shell
netlify --telemetry-disable
```

##### 3. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                 |
| ------- | ------------------------------------ |
| Linux   | `$HOME/.netlify/config.json`         |
| macOS   | `$HOME/.netlify/config.json`         |
| Windows | `%USERPROFILE%\.netlify\config.json` |

###### Content

```json
{
  "telemetryDisabled": true
}
```

##### 4. Visit link(s) for more details

1. [Alternative environment variable](https://cli.netlify.com/#telemetry)

    > Set `DO_NOT_TRACK=1` in the Netlify CLI process environment to disable usage and error telemetry.

### [Scaleway CLI (v2)](https://www.scaleway.com/en/cli/)

> Send usage statistics and diagnostics.

- [Telemetry details](https://github.com/scaleway/scaleway-cli/blob/master/docs/commands/config.md)
- [Privacy policy](https://www.scaleway.com/en/privacy-policy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
scw config set send-telemetry=false
```

### [Stripe CLI](https://stripe.com/docs/stripe-cli)

> The Stripe CLI includes a telemetry feature that collects some usage data. This feature is enabled by default.

- [Telemetry details](https://github.com/stripe/stripe-cli/wiki/telemetry)
- [Privacy policy](https://stripe.com/privacy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
STRIPE_CLI_TELEMETRY_OPTOUT=1
```

### [Tilt](https://tilt.dev)

> Tilt sends anonymized data about how you use it.

- [Telemetry details](https://docs.tilt.dev/telemetry_faq.html)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DO_NOT_TRACK=1
```

## Communications

### [Mattermost Server](https://mattermost.com/)

> As described in the privacy policy in each Mattermost server, telemetry data optionally shared from your Mattermost servers is used to identify security and reliability issues, to analyze and fix software problems, to help improve the quality of Mattermost software and related services, and to make design decisions for future releases.

- [Telemetry details](https://docs.mattermost.com/administration-guide/manage/telemetry)
- [Privacy policy](https://about.mattermost.com/default-privacy-policy/)

List of known telemetry channels:

#### [Diagnostic data](https://docs.mattermost.com/administration-guide/manage/telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ❌          | ❌            | ✔            |

- [Telemetry details](https://github.com/mattermost/mattermost/issues/9466)

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
MM_LOGSETTINGS_ENABLEDIAGNOSTICS=false
```

#### [Security Update Check](https://docs.mattermost.com/administration-guide/manage/telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ❌          | ✔            | ❌            |

- [Telemetry details](https://github.com/mattermost/mattermost/issues/9466)

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
MM_SERVICESETTINGS_ENABLESECURITYFIXALERT=false
```

#### Self-hosted usage telemetry

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable self-hosted telemetry](https://docs.mattermost.com/administration-guide/manage/telemetry)

    > In the self-hosted System Console, disable telemetry sharing. Cloud administrators cannot disable this collection.

## Database

### [Aerospike](https://aerospike.com/)

> Aerospike Telemetry is a feature that allows us to collect certain use data - not the database data - on your Aerospike Community Edition server use.

- [Telemetry details](https://aerospike.com/aerospike-telemetry/)
- [Privacy policy](https://aerospike.com/forms/privacy-policy/)

List of known telemetry channels:

#### [Standalone Telemetry Agent usage data](https://github.com/aerospike/aerospike-telemetry-agent/blob/master/doc/README.md)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Restart Aerospike or the Telemetry Agent after changing telemetry settings.

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 💻 Machine

```shell
/opt/aerospike/telemetry/telemetry.py /etc/aerospike/telemetry.conf --disable
```

##### 2. Edit config file (INI)

###### Scope: 💻 Machine

Path: `/etc/aerospike/telemetry.conf`

###### Content

```ini
[main]
disable = true
```

### [Feast](https://feast.dev/)

> Feast SDK usage reporting records method calls and exceptions. Recent versions require explicit opt-in.

- [Telemetry details](https://docs.feast.dev/v0.37-branch/reference/usage)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage and error reports

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
FEAST_USAGE=False
```

### [Feast 0.10](https://feast.dev/)

> Feast 0.10 collects anonymized error reports and usage statistics, enabled by default.

- [Telemetry details](https://rtd.feast.dev/en/v0.10.8/_modules/feast/telemetry.html)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage and error reports

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
FEAST_TELEMETRY=False
```

### [InfluxDB 2](https://www.influxdata.com/)

> InfluxData collects information about the usage of InfluxDB. This “phone home” capability is intended to provide us with information about the broader user community and an understanding of how the platform is being used.

- [Telemetry details](https://www.influxdata.com/telemetry/)
- [Privacy policy](https://www.influxdata.com/legal/privacy-policy/)

List of known telemetry channels:

#### [Usage data (InfluxDB 2)](https://docs.influxdata.com/influxdb/v2/reference/config-options/)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
INFLUXD_REPORTING_DISABLED=true
```

##### 2. Visit link(s) for more details

1. [Disable usage data reporting](https://docs.influxdata.com/influxdb/v2/reference/config-options/)

    > Start InfluxDB 2 with `--reporting-disabled`.

##### 3. Edit config file (YAML)

###### Scope: 👤 User

| OS      | Path                                |
| ------- | ----------------------------------- |
| Linux   | `$INFLUXD_CONFIG_PATH/config.yaml`  |
| macOS   | `$INFLUXD_CONFIG_PATH/config.yaml`  |
| Windows | `%INFLUXD_CONFIG_PATH%\config.yaml` |

###### Content

```yaml
reporting-disabled: true
```

### [InfluxDB 3 Core and Enterprise](https://www.influxdata.com/)

> InfluxDB 3 collects operational and usage metrics, including instance and query activity. Telemetry is sent to InfluxData unless disabled.

- [Telemetry details](https://docs.influxdata.com/influxdb3/core/reference/telemetry/)
- [Privacy policy](https://www.influxdata.com/legal/privacy-policy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
INFLUXDB3_DISABLE_TELEMETRY_UPLOAD=true
```

##### 2. Visit link(s) for more details

1. [Disable telemetry with a server flag](https://docs.influxdata.com/influxdb3/core/reference/telemetry/)

    > Start InfluxDB 3 with `influxdb3 serve --disable-telemetry-upload`.

2. [Earlier InfluxDB 3 environment variable](https://docs.influxdata.com/influxdb3/core/reference/config-options/)

    > Releases before 3.11 used `INFLUXDB3_TELEMETRY_DISABLE_UPLOAD=true`. The legacy name remains recognized as a deprecated alias.

### [Materialize](https://materialize.com/)

> Unless disabled, upon startup and once an hour materialized reports some anonymous telemetry data to a central server operated by materialize.com.

- [Telemetry details](https://materialize.io/docs/cli/#telemetry)
- [Privacy policy](https://materialize.com/privacy-policy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable telemetry for a single invocation](https://materialize.com/docs/cli/#telemetry)

    > If you would like to disable telemetry collection or uploading for a single invocation, pass the `--disable-telemetry` flag, for example:
    > ```shell
    > materialized --disable-telemetry
    > ```

### [Meltano](https://www.meltano.com/)

> By default, Meltano shares anonymous usage data with the Meltano team using Snowplow.

- [Telemetry details](https://docs.meltano.com/reference/settings#send_anonymous_usage_stats)
- [Privacy policy](https://www.meltano.com/privacy.html/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
MELTANO_SEND_ANONYMOUS_USAGE_STATS=false
```

##### 2. Visit link(s) for more details

1. [New project](https://docs.meltano.com/reference/command-line-interface#init)

    > When creating a new project, pass `--no-usage-stats` to meltano init

2. [Existing project](https://docs.meltano.com/reference/settings#send_anonymous_usage_stats)

    > In an existing project, disable `send_anonymous_usage_stats` setting

#### [Usage data (alternative environment variable)](https://docs.meltano.com/reference/settings#disable_tracking)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Disables all tracking when set to a truthy value.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
MELTANO_DISABLE_TRACKING=true
```

### [Quilt](https://quiltdata.com/)

> Quilt collect anonymous usage statistics to find bugs and prioritize features.

- [Telemetry details](https://docs.quilt.bio/quilt-python-sdk/api-reference/cli)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
QUILT_DISABLE_USAGE_METRICS=True
```

##### 2. Run command

###### Scope: 👤 User

```shell
quilt3 disable-telemetry
```

### [TimescaleDB](https://www.timescale.com/)

> We enable anonymous usage sharing to help us better understand and assist TimescaleDB users, as well as provide automated version checks.

- [Telemetry details](https://www.tigerdata.com/docs/deploy/self-hosted/configuration/timescaledb-config)
- [Privacy policy](https://www.timescale.com/legal/privacy)

List of known telemetry channels:

#### Usage data and automatic version checks

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ✔            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 💻 Machine

```shell
psql -c "ALTER SYSTEM SET timescaledb.telemetry_level=off"
```

##### 2. Visit link(s) for more details

1. [Disable in PostgreSQL configuration](https://www.tigerdata.com/docs/deploy/self-hosted/configuration/timescaledb-config)

    > Set `timescaledb.telemetry_level=off` in the server's postgresql.conf. The file location depends on deployment; apply the server configuration change as required.

## Development

### [aliBuild](https://github.com/alisw/alibuild)

> aliBuild has begun gathering anonymous aggregate user behaviour analytics.

- [Telemetry details](https://github.com/alisw/alibuild/blob/master/ANALYTICS.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
ALIBUILD_NO_ANALYTICS=1
```

##### 2. Run command

###### Scope: 👤 User

```shell
aliBuild analytics off
```

### [Angular](https://angular.dev/)

> When installing the Angular CLI or upgrading an existing version, you are prompted to allow global collection of usage statistics. If you say no or skip the prompt, no data is collected.

- [Telemetry details](https://angular.dev/cli/analytics/disable)
- Privacy policy: ❌

List of known telemetry channels:

#### [Usage data](https://angular.dev/cli/analytics/disable)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Share usage data with Angular team.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
NG_CLI_ANALYTICS=false
```

##### 2. Run command

###### Scope: 👤 User

```shell
ng analytics off --global
```

#### [Workspace analytics](https://angular.dev/cli/analytics/disable)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Run within an Angular workspace. Without --global the setting is not written to the global user configuration.

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
ng analytics off
```

#### [Custom analytics (before Angular CLI v15)](https://github.com/angular/angular-cli/blob/14.2.x/docs/design/analytics.md)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

- [Telemetry details](https://github.com/angular/angular-cli/blob/14.2.x/docs/design/analytics.md)

> Gather usage data in your own Google Analytics. This configuration option is separate from and in addition to other usage analytics that your users may be sharing with Google.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
NG_CLI_ANALYTICS_SHARE=false
```

##### 2. Run command

###### Scope: 👤 User

```shell
ng config --global --remove cli.analyticsSharing
```

##### 3. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                 |
| ------- | ------------------------------------ |
| Linux   | `$HOME/.angular-config.json`         |
| macOS   | `$HOME/.angular-config.json`         |
| Windows | `%USERPROFILE%\.angular-config.json` |

###### Content

```json
{
  "cli": {
    "analyticsSharing": "<- REMOVE THIS KEY"
  }
}
```

### [Appc Daemon](https://github.com/appcelerator/appc-daemon)

> The telemetry system is implemented in the appcd-telemetry pacakge and provides a service for collecting time and counter-based information and sending it to the Appc cloud for processing.

- [Telemetry details](https://github.com/appcelerator/appc-daemon/blob/master/docs/Development/appcd/Architecture/Telemetry.md)
- [Privacy policy](https://www.axway.com/en/privacy-statement)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
APPCD_TELEMETRY=0
```

##### 2. Run command

###### Scope: 👤 User

```shell
appcd config set telemetry.enabled false --force
```

### [App Center CLI](https://github.com/microsoft/appcenter-cli/)

> App Center CLI would like to collect data about how users use CLI commands and some problems they encounter.

- Privacy policy: ❌

List of known telemetry channels:

#### Usage data (command)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
appcenter telemetry off
```

#### [Usage data (env. var)](https://github.com/microsoft/appcenter-cli/blob/master/src/util/profile/telemetry.ts)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
MOBILE_CENTER_TELEMETRY=off
```

#### [Usage data (JSON file)](https://github.com/microsoft/appcenter-cli/blob/master/src/util/profile/telemetry.ts)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                             |
| ------- | ------------------------------------------------ |
| Linux   | `$HOME/.appcenter-cli/telemetryEnabled.json`     |
| macOS   | `$HOME/.appcenter-cli/telemetryEnabled.json`     |
| Windows | `%APPDATA%\.appcenter-cli\telemetryEnabled.json` |

###### Content

```json
false
```

### [Arduino CLI](https://docs.arduino.cc/arduino-cli/)

> Arduino CLI checks for new releases every 24 hours.

- [Telemetry details](https://docs.arduino.cc/arduino-cli/installation)
- Privacy policy: ❌

List of known telemetry channels:

#### [Update check](https://docs.arduino.cc/arduino-cli/installation)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
ARDUINO_UPDATER_ENABLE_NOTIFICATION=false
```

##### 2. Run command

###### Scope: 👤 User

```shell
arduino-cli config set updater.enable_notification false
```

### [AWS Amplify CLI (Gen 1)](https://aws.amazon.com/amplify/)

> AWS Amplify CLI sends anonymized information such as system metadata, usage metrics and errors.

- [Telemetry details](https://docs.amplify.aws/gen1/react/tools/cli/reference/usage-data/)
- [Privacy policy](https://aws.amazon.com/compliance/data-privacy-faq/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Usage data preference applies to the CLI installation on the machine.

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 💻 Machine

```shell
amplify configure --usage-data-off
```

### [Bot Framework CLI](https://github.com/microsoft/botframework-cli)

> Privacy is very important to us. BF CLI contains optional instrumentation that is designed to help us improve the tool based on anonymous usage patterns. It is disabled, opted-out by default.

- [Telemetry details](https://github.com/microsoft/botframework-cli#privacy)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### [Usage data](https://github.com/microsoft/botframework-cli/tree/main/packages/cli#bf-configsettelemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
BF_CLI_TELEMETRY=false
```

##### 2. Run command

###### Scope: 👤 User

```shell
bf config:set:telemetry --disable
```

### [BuildBuddy](https://www.buildbuddy.io/)

> At BuildBuddy, we collect telemetry for the purpose of helping us build a better BuildBuddy.

- [Telemetry details](https://www.buildbuddy.io/docs/config-telemetry/)
- [Privacy policy](https://www.buildbuddy.io/privacy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> The telemetry data we collect is reported once per day and contains only aggregate stats like invocation counts and feature usage information. Our telemetry infrastructure is also used to report when important security updates are available.

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Telemetry | Using commandline flag](https://www.buildbuddy.io/docs/config-telemetry/)

    > Provide `--disable_telemetry=true` flag.

#### Usage data (Google Analytics)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> We also use Google Analytics to collect pseudonymized usage data about how users are using the BuildBuddy product and how well it is performing.

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Google Analytics | Using commandline flag](https://www.buildbuddy.io/docs/config-telemetry/)

    > Provide `--disable_ga=true` flag.

### [Capacitor](https://capacitorjs.com)

> Capacitor collects anonymous telemetry data about general CLI usage. The CLI allows users to disable collection.

- [Telemetry details](https://capacitorjs.com/docs/cli/telemetry)
- [Privacy policy](https://ionic.io/privacy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
npx cap telemetry off
```

### [Carbon Design System](https://www.carbondesignsystem.com/)

> Carbon telemetry runs during CI installations outside pull requests on specified IBM and Carbon Design System GitHub remotes.

- [Telemetry details](https://www.carbondesignsystem.com/support/faqs#telemetry)
- [Privacy policy](https://www.ibm.com/privacy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CARBON_TELEMETRY_DISABLED=1
```

### [choosenim](https://github.com/dom96/choosenim)

> Starting with version 0.3.0, choosenim has the ability to gather anonymous aggregate user behaviour analytics and to report them to Google Analytics.

- [Telemetry details](https://github.com/dom96/choosenim/blob/master/analytics.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CHOOSENIM_NO_ANALYTICS=1
```

##### 2. Visit link(s) for more details

1. [Disable analytics using DO_NOT_TRACK](https://github.com/dom96/choosenim/blob/master/analytics.md)

    > Set `DO_NOT_TRACK=1` in the choosenim process environment as an alternative to CHOOSENIM_NO_ANALYTICS=1.

### [CocoaPods](https://cocoapods.org/)

> First up, we don't want to know anything about your app. So in order to know unique targets we use your project's target UUID as an identifier. These are a hash of your MAC address, Xcode's process id and the time of target creation (but we only know the UUID/hash, so your MAC address is unknown to us). These UUIDs never change in a project's lifetime (contrary to, for example, the bundle identifier). We double hash it just to be super safe.

- [Telemetry details](https://blog.cocoapods.org/Stats/)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
COCOAPODS_DISABLE_STATS=true
```

### [code-server](https://github.com/coder/code-server)

> We use the data collected only to improve code-server.

- [Telemetry details](https://github.com/coder/code-server/blob/main/docs/FAQ.md)
- [Privacy policy](https://coder.com/legal/privacy-policy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Using commandline flag](https://github.com/coder/code-server/blob/main/docs/FAQ.md)

    > Use the `--disable-telemetry` flag to completely disable telemetry.

#### Update check

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable update checks](https://github.com/coder/code-server/blob/main/src/node/cli.ts)

    > Pass `--disable-update-check` when starting code-server.

### [Apache Cordova CLI](https://cordova.apache.org)

> Cordova CLI 12.x documented a voluntary telemetry opt-in prompt and commands to turn usage reporting on or off.

- [Telemetry details](https://cordova.apache.org/archive/docs/en/12.x-2025.01/reference/cordova-cli/#cordova-telemetry-command)
- [Privacy policy](https://cordova.apache.org/privacy/)

List of known telemetry channels:

#### [Usage data](https://cordova.apache.org/archive/docs/en/12.x-2025.01/reference/cordova-cli/#cordova-telemetry-command)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
cordova telemetry off
```

##### 2. Visit link(s) for more details

1. [Disable telemetry for one command](https://cordova.apache.org/archive/docs/en/12.x-2025.01/reference/cordova-cli/#cordova-telemetry-command)

    > Pass `--no-telemetry` when invoking a Cordova CLI command.

### [Cube.js](https://cube.dev/)

> Cube.js collects high-level anonymous usage statistics for servers started in development mode. It doesn't track any credentials, schema contents or queries issued. This statistics is used solely for the purpose of constant cube.js improvement.

- [Telemetry details](https://cube.dev/docs/config#options-reference-telemetry)
- [Privacy policy](https://cube.dev/privacy-policy)

List of known telemetry channels:

#### [Usage data](https://cube.dev/docs/reference/environment-variables#general)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CUBEJS_TELEMETRY=false
```

#### Usage data (per-project)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable per-project usage data reporting](https://cube.dev/docs/config#options-reference-telemetry)

    > You can opt out by setting telemetry option to false: `module.exports = { telemetry: false, };`

### [Dagster](https://dagster.io/)

> As an open source project, we collect usage statistics to better understand how users engage with Dagster and to inform development priorities.

- [Telemetry details](https://docs.dagster.io/getting-started/telemetry)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data (config file)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (YAML)

###### Scope: 👤 User

| OS      | Path                          |
| ------- | ----------------------------- |
| Linux   | `$DAGSTER_HOME/dagster.yaml`  |
| macOS   | `$DAGSTER_HOME/dagster.yaml`  |
| Windows | `%DAGSTER_HOME%\dagster.yaml` |

###### Content

```yaml
telemetry:
  enabled: false
```

#### [Usage data (environment variable)](https://github.com/dagster-io/dagster/blob/master/python_modules/dagit/dagit/telemetry.py)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DAGSTER_DISABLE_TELEMETRY=ANY_VALUE
```

### [Docker Desktop](https://www.docker.com/products/docker-desktop)

> Docker Desktop can collect application usage statistics and crash reports and can check for available updates.

- [Telemetry details](https://docs.docker.com/desktop/settings-and-maintenance/settings/)
- [Privacy policy](https://www.docker.com/legal/privacy)

List of known telemetry channels:

#### Usage statistics and crash reports

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable usage statistics](https://docs.docker.com/desktop/settings-and-maintenance/settings/)

    > In Docker Desktop Settings > General, turn off Send usage statistics.

2. [Disable managed analytics](https://docs.docker.com/desktop/enterprise/hardened-desktop/settings-management/configure-json-file/)

    > For enterprise-managed Docker Desktop, set `analyticsEnabled` to `false` in managed settings.

#### Update checks

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable automatic update checks](https://docs.docker.com/desktop/settings-and-maintenance/settings/)

    > In Docker Desktop Settings > Software updates, turn off Automatically check for updates. This controls update notifications without an enterprise-managed installation.

2. [Disable managed update checks](https://docs.docker.com/desktop/enterprise/hardened-desktop/settings-management/configure-json-file/)

    > Set `disableUpdate` to `true` in Docker Desktop enterprise Settings Management.

#### Windows MSI installer analytics

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable MSI installer analytics](https://docs.docker.com/desktop/enterprise/enterprise-deployment/msi-install-and-configure/)

    > Pass `DISABLEANALYTICS=1` when installing Docker Desktop with the Windows MSI.

### [.NET Interactive](https://github.com/dotnet/interactive)

> .NET Interactive telemetry includes startup and CLI actions, hashed notebook package names, and notebook cell languages.

- [Telemetry details](https://github.com/dotnet/interactive/blob/main/README.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DOTNET_INTERACTIVE_CLI_TELEMETRY_OPTOUT=1
```

### [dotnet-svcutil](https://docs.microsoft.com/en-us/dotnet/core/additional-tools/dotnet-svcutil-guide)

> Anonymous telemetry information collection.

- [Telemetry details](https://github.com/dotnet/wcf/blob/main/release-notes/dotnet-svcutil-notes.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DOTNET_SVCUTIL_TELEMETRY_OPTOUT=1
```

### [DVC](https://dvc.org/)

> To help us better understand how DVC is used and improve it, DVC captures and reports anonymized usage statistics.

- [Telemetry details](https://dvc.org/doc/user-guide/analytics)
- [Privacy policy](https://dvc.org/doc/user-guide/privacy)

List of known telemetry channels:

#### Usage Analytics

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DVC_NO_ANALYTICS=true
```

##### 2. Run command

###### Scope: 💻 Machine

```shell
dvc config core.analytics false --system
```

###### Scope: 👤 User

```shell
dvc config core.analytics false --global
```

### [Ember CLI](https://cli.emberjs.com/)

> Ember-cli tracks (only) the following data points: ember-cli version, build/rebuild/live-reload times, how many errors occurred.

- [Telemetry details](https://github.com/ember-cli/ember-cli/blob/master/docs/analytics.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                       |
| ------- | -------------------------- |
| Linux   | `$HOME/.ember-cli`         |
| macOS   | `$HOME/.ember-cli`         |
| Windows | `%USERPROFILE%\.ember-cli` |

###### Content

```json
{
  "disableAnalytics": true
}
```

##### 2. Visit link(s) for more details

1. [Disable usage data reporting](https://github.com/ember-cli/ember-cli/pull/2923)

    > You can also disable analytics on per-command basis by adding '--disable-analytics' option

### [Fastlane](https://fastlane.tools/)

> fastlane tracks a few key metrics to understand how developers are using the tool and to help us know what areas need improvement. No personal/sensitive information is ever collected.

- [Telemetry details](https://docs.fastlane.tools/#metrics)
- [Privacy policy](https://www.google.com/policies/privacy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
FASTLANE_OPT_OUT_USAGE=YES
```

##### 2. Visit link(s) for more details

1. [Per-project (Fastfile)](http://docs.fastlane.tools/actions/opt_out_usage/#opt_out_usage)

    > Add `opt_out_usage` at the top of your Fastfile to disable metrics collection.

### [Flagsmith API (historical self-hosted)](https://flagsmith.com/)

> Early self-hosted Flagsmith API installations could send installation counts and server details at startup.

- [Telemetry details](https://github.com/dhanesh/flagsmith-api#api-telemetry)
- [Privacy policy](https://flagsmith.com/privacy-policy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
ENABLE_TELEMETRY=False
```

### [Flutter](https://flutter.dev/)

> If you have not opted-out of Flutter's analytics and crash reporting, when a flutter command crashes it attempts to send a crash report to Google in order to help Google contribute improvements to Flutter over time.

- [Telemetry details](https://docs.flutter.dev/reference/crash-reporting)
- [Privacy policy](https://policies.google.com/privacy)

List of known telemetry channels:

#### Analytics and crash reporting

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
flutter --disable-analytics
```

#### [Analytics and crash reporting (historical CLI config)](https://flutter.googlesource.com/mirrors/flutter/+/refs/tags/3.22.0-27.0.pre/packages/flutter_tools/lib/runner.dart)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

> In Flutter SDK releases using the legacy config command, the analytics setting also controls crash reports. Prefer the top-level --disable-analytics option in current versions.

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
flutter config --no-analytics
```

### [Gatsby](https://www.gatsbyjs.com/)

> Gatsby contains a telemetry feature that collects anonymous usage information that is used to help improve Gatsby for all users. The Gatsby user base is growing very rapidly. It’s important that our small team and the greater community will better understand the usage patterns, so we can best decide how to design future features and prioritize current work.

- [Telemetry details](https://www.gatsbyjs.com/docs/telemetry/)
- [Privacy policy](https://www.gatsbyjs.com/privacy-policy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
GATSBY_TELEMETRY_DISABLED=1
```

##### 2. Run command

###### Scope: 👤 User

```shell
gatsby telemetry --disable
```

### [Go](https://go.dev/)

> Instrumentation will be added to the Go command-line tools written and distributed by the Go team, such as the `go` command, the Go compiler, `gopls`, and `govulncheck`.

- [Telemetry details](https://go.dev/doc/telemetry)
- [Privacy policy](https://policies.google.com/privacy)

List of known telemetry channels:

#### [Usage data](https://go.dev/doc/telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Go 1.23 and newer provide on, off, and local-only modes. The opt-in command enables uploads, while opt-out disables local collection too.

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
go telemetry off
```

### [Hasura GraphQL engine](https://hasura.io)

> The Hasura GraphQL engine collects anonymous telemetry data that helps the Hasura team in understanding how the product is being used and in deciding what to focus on next.

- [Telemetry details](https://hasura.io/docs/2.0/deployment/graphql-engine-flags/reference/)
- [Privacy policy](https://hasura.io/legal/hasura-privacy-policy)

List of known telemetry channels:

#### [GraphQL Engine server usage data](https://hasura.io/docs/2.0/deployment/graphql-engine-flags/reference/)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Disable telemetry collection by the Hasura GraphQL Engine server.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
HASURA_GRAPHQL_ENABLE_TELEMETRY=false
```

##### 2. Visit link(s) for more details

1. [Disable server telemetry using a flag](https://hasura.io/docs/2.0/deployment/graphql-engine-flags/reference/)

    > Start Hasura GraphQL Engine with `--enable-telemetry=false`.

#### Hasura CLI usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> CLI execution metadata can be disabled in the Hasura CLI user configuration.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                |
| ------- | ----------------------------------- |
| Linux   | `$HOME/.hasura/config.json`         |
| macOS   | `$HOME/.hasura/config.json`         |
| Windows | `%USERPROFILE%\.hasura\config.json` |

###### Content

```json
{
  "enable_telemetry": false
}
```

### [Humbug](https://github.com/bugout-dev/humbug)

> Humbug lets you collect basic system information and crash reports while respecting your users' privacy.

- Privacy policy: ❌

List of known telemetry channels:

#### [Usage data](https://github.com/bugout-dev/humbug/issues/13)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> For people who want to opt out of any Humbug reporting across any tool with a single setting.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
BUGGER_OFF=1
```

### [ImageGear](https://www.accusoft.com/products/imagegear-collection/imagegear/)

> By using the TOOLKIT with an Evaluation License, you hereby agree to allow ACCUSOFT to collect and monitor data about which of the TOOLKIT API calls you use and which of our sample programs you use. We use this tracking information to determine which areas of the TOOLKIT are most (and least) popular to improve our SDK capabilities and our samples in the future. The tracking information is anonymized in such a way that neither ACCUSOFT nor anybody else can associate this information with you. Please note that no usage data is collected for a licensed TOOLKIT.

- [Telemetry details](https://www.accusoft.com/company/legal/toolkit-software-license-agreement/)
- [Privacy policy](https://www.accusoft.com/company/privacy-statement/)

List of known telemetry channels:

#### [Usage data](https://help.accusoft.com/ImageGear/v18.8/Linux/Installation.html)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

> ImageGear for C and C++

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

| OS    | Variable Name    |
| ----- | ---------------- |
| Linux | `IG_PRO_OPT_OUT` |
Value: `YES`

### [Ionic CLI](https://ionicframework.com/)

> The CLI sends usage data to Ionic to create a better experience.

- [Telemetry details](https://ionicframework.com/docs/cli/configuration#telemetry)
- [Privacy policy](https://ionicframework.com/privacy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
ionic config set --global telemetry false
```

### [Local WP](https://localwp.com/)

> Local WP offers separate opt-in usage and error reporting settings.

- [Telemetry details](https://localwp.com/data-reporting/)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage reporting

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable usage reporting](https://localwp.com/data-reporting/)

    > Open Local Preferences > Advanced and turn off usage reporting.

#### Error reporting

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable error reporting](https://localwp.com/data-reporting/)

    > Open Local Preferences > Advanced and turn off error reporting.

### [MeiliSearch](https://github.com/meilisearch/MeiliSearch)

> Meilisearch collects anonymous general usage information to understand product feature usage.

- [Telemetry details](https://www.meilisearch.com/docs/resources/help/telemetry)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
MEILI_NO_ANALYTICS=true
```

##### 2. Visit link(s) for more details

1. [Disable analytics using a flag](https://www.meilisearch.com/docs/resources/help/telemetry)

    > Start Meilisearch with `--no-analytics`.

2. [Disable analytics in TOML](https://www.meilisearch.com/docs/resources/self_hosting/configuration/reference#disable-analytics)

    > Set `no_analytics = true` in the Meilisearch config.toml file.

### [ML.NET CLI](https://docs.microsoft.com/en-us/dotnet/machine-learning/automate-training-with-cli)

> The ML.NET CLI includes a telemetry feature that collects anonymous usage data that is aggregated for use by Microsoft.

- [Telemetry details](https://docs.microsoft.com/en-us/dotnet/machine-learning/resources/ml-net-cli-telemetry)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
MLDOTNET_CLI_TELEMETRY_OPTOUT=True
```

### [mssql-cli](https://github.com/dbcli/mssql-cli)

> By default, Microsoft collects anonymous usage data in order to improve the user experience. The usage data collected allows the team to prioritize features and bug fixes.

- [Telemetry details](https://github.com/dbcli/mssql-cli/blob/master/doc/telemetry_guide.md)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
MSSQL_CLI_TELEMETRY_OPTOUT=True
```

### [.NET Core SDK](https://docs.microsoft.com/en-us/dotnet/core/tools/index)

> The NET Core SDK includes a telemetry feature that collects usage data and exception information when the .NET Core CLI crashes. The .NET Core CLI comes with the .NET Core SDK and is the set of verbs that enable you to build, test, and publish your .NET Core apps. It's important that the .NET team understands how the tools are used so they can be improved. Information on failures helps the team resolve problems and fix bugs.

- [Telemetry details](https://docs.microsoft.com/en-us/dotnet/core/tools/telemetry)
- [Privacy policy](https://go.microsoft.com/fwlink/?LinkID=528096)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DOTNET_CLI_TELEMETRY_OPTOUT=true
```

### [Next.js](https://nextjs.org)

> Next.js collects completely anonymous telemetry data about general usage. Participation in this anonymous program is optional, and you may opt-out if you'd not like to share any information.

- [Telemetry details](https://nextjs.org/telemetry)
- [Privacy policy](https://vercel.com/legal/privacy-policy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
NEXT_TELEMETRY_DISABLED=1
```

##### 2. Run command

###### Scope: 👤 User

```shell
npx next telemetry disable
```

### [NocoDB](https://www.nocodb.com/)

> NocoDB collects telemetry.

- [Telemetry details](https://nocodb.com/docs/self-hosting/environment-variables)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
NC_DISABLE_TELE=1
```

#### Sentry error reports

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
NC_DISABLE_ERR_REPORTS=true
```

### [Nuxt](https://nuxt.com/)

> Nuxt Telemetry collects anonymous telemetry data about general usage. This helps us to accurately gauge feature usage and customization across all our users.

- [Telemetry details](https://github.com/nuxt/telemetry/blob/main/README.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
NUXT_TELEMETRY_DISABLED=1
```

##### 2. Run command

###### Scope: 👤 User

```shell
npx @nuxt/telemetry disable --global
```

##### 3. Visit link(s) for more details

1. [Alternative environment variable](https://github.com/nuxt/telemetry/blob/main/README.md)

    > Set `DO_NOT_TRACK=1` to disable Nuxt telemetry.

2. [Disable project telemetry](https://github.com/nuxt/telemetry/blob/main/README.md)

    > Set `telemetry: false` in your Nuxt project configuration.

#### [Usage data (Nuxt 2 CLI)](https://nuxt.com/docs/2.x/api/configuration/configuration-telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> For Nuxt 2.13 and later, configure the global telemetry preference using the Nuxt 2 CLI.

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
npx nuxt telemetry disable --global
```

### [One Codex API - Python Client Library and CLI](https://www.onecodex.com/)

> One Codex CLI logs errors to One Codex's Sentry server.

- [Telemetry details](https://github.com/onecodex/onecodex/pull/62)
- Privacy policy: ❌

List of known telemetry channels:

#### Error reports

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
ONE_CODEX_NO_TELEMETRY=True
```

### [Ory](https://www.ory.sh/)

> Ory telemetry can be disabled, but one startup identification event is still transmitted.

- [Telemetry details](https://www.ory.com/docs/oss/telemetry)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data (startup identification remains)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
SQA_OPT_OUT=true
```

##### 2. Visit link(s) for more details

1. [Disable ongoing usage reporting](https://www.ory.com/docs/oss/telemetry#opt-out)

    > Start the supported Ory service with `--sqa-opt-out`. One startup identification event is still sent.

2. [Historical YAML setting](https://www.ory.com/docs/oss/telemetry)

    > Older Ory services may support `sqa.opt_out: true`. Confirm compatibility with your release.

### [Oryx](https://github.com/microsoft/Oryx)

> When utilized within Azure services, this project collects usage data and sends it to Microsoft to help improve our products and services.

- [Telemetry details](https://github.com/microsoft/Oryx#datatelemetry)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
ORYX_DISABLE_TELEMETRY=true
```

### [Lightstep OpenTelemetry Node Launcher (deprecated)](https://github.com/lightstep/otel-launcher-node/)

> The deprecated launcher could export host metrics to Lightstep. LS_METRICS_HOST_ENABLED does not disable instrumented application spans.

- [Telemetry details](https://github.com/lightstep/otel-launcher-node/blob/main/README.md)
- Privacy policy: ❌

List of known telemetry channels:

#### [Host metrics export](https://github.com/lightstep/otel-launcher-node/blob/main/README.md)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Disables launcher host metrics, not general OpenTelemetry traces.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
LS_METRICS_HOST_ENABLED=0
```

### [Pants](https://www.pantsbuild.org/)

> Pants can optionally send anonymized telemetry to the Pants project. This data helps us develop and improve Pants by detecting bugs, analyzing usage patterns, and so on. Telemetry is sent in the background, so it doesn't slow down your Pants runs. No telemetry is sent until you opt in to this feature.

- [Telemetry details](https://www.pantsbuild.org/2.32/docs/using-pants/anonymous-telemetry)
- [Privacy policy](https://www.pantsbuild.org/2.32/docs/using-pants/anonymous-telemetry)

List of known telemetry channels:

#### [Usage data](https://www.pantsbuild.org/2.32/reference/subsystems/anonymous-telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
PANTS_ANONYMOUS_TELEMETRY_ENABLED=false
```

##### 2. Visit link(s) for more details

1. [Using commandline flag](https://www.pantsbuild.org/2.32/docs/using-pants/anonymous-telemetry)

    > Provide `--no-anonymous-telemetry-enabled` flag.

2. [Using config file](https://www.pantsbuild.org/2.32/docs/using-pants/anonymous-telemetry)

    > To explicitly opt out of telemetry and silence any logging about it add this to your `pants.toml`:
    > ```toml
    > [anonymous-telemetry]
    > enabled = false
    > ```

### [Microsoft Power Platform CLI](https://learn.microsoft.com/en-us/power-platform/developer/cli/introduction)

> The software may collect information about you and your use of the software and send it to Microsoft. Microsoft may use this information to provide services and improve our products and services.

- [Telemetry details](https://learn.microsoft.com/en-us/power-platform/developer/cli/reference/telemetry)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
PP_TOOLS_TELEMETRY_OPTOUT=1
```

##### 2. Run command

###### Scope: 👤 User

```shell
pac telemetry disable
```

### [Prisma 8](https://www.prisma.io/)

> Prisma CLI telemetry can be disabled by a saved CLI preference or environment overrides.

- [Telemetry details](https://www.prisma.io/docs/cli/telemetry)
- [Privacy policy](https://pris.ly/privacy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
PRISMA_DISABLE_TELEMETRY=1
```

##### 2. Run command

###### Scope: 👤 User

```shell
prisma telemetry disable
```

##### 3. Visit link(s) for more details

1. [Alternative environment variable](https://www.prisma.io/docs/cli/telemetry)

    > Set `DO_NOT_TRACK=1` to disable telemetry for a Prisma CLI invocation.

### [Prisma 6–7](https://www.prisma.io/)

> Prisma 6 and 7 CLI and Studio use the checkpoint service for usage reporting. Error reports require confirmation.

- [Telemetry details](https://www.prisma.io/docs/orm/v6/tools/prisma-cli)
- [Privacy policy](https://pris.ly/privacy)

List of known telemetry channels:

#### [Usage data (Prisma 6)](https://www.prisma.io/docs/orm/v6/tools/prisma-cli)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Invocations of the prisma CLI and general usage of Studio results in data being sent to the telemetry server at https://checkpoint.prisma.io.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CHECKPOINT_DISABLE=1
```

#### [Error reporting (Prisma 6)](https://www.prisma.io/docs/orm/v6/tools/prisma-cli)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

> Before an error report is submitted, there will always be a prompt asking you to confirm or deny the submission of the error report!

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable error reporting](https://www.prisma.io/docs/orm/v6/tools/prisma-cli)

    > You can opt-out of data collection by responding to the interactive prompt with no.

### [projector-cli](https://github.com/projector-cli/projector-cli)

> Projector uses Application Insights to understand and fix CLI errors.

- [Telemetry details](https://github.com/projector-cli/projector-cli/blob/main/README.md)
- Privacy policy: ❌

List of known telemetry channels:

#### CLI error reports

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
TELEMETRY_ENABLED=0
```

##### 2. Visit link(s) for more details

1. [Disable per-project error telemetry](https://github.com/projector-cli/projector-cli/blob/main/README.md)

    > Set `TELEMETRY_ENABLED=0` in the project's `.projector.env` file.

### [PROSE Code Accelerator SDK](https://www.microsoft.com/en-us/research/group/prose/)

> PROSE sends telemetry information for the purpose of improving the product. The data collected is not used to identify any person.

- [Telemetry details](https://docs.microsoft.com/en-us/python/api/overview/azure/prose/config#configuration-settings)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
PROSE_TELEMETRY_OPTOUT=ANY_VALUE
```

##### 2. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                      |
| ------- | ----------------------------------------- |
| Linux   | `$HOME/.config/prose/config.json`         |
| macOS   | `$HOME/.config/prose/config.json`         |
| Windows | `%USERPROFILE%\.config\prose\config.json` |

###### Content

```json
{
  "telemetry_opt_out": true
}
```

### [pytket](https://github.com/CQCL/pytket)

> pytket features a telemetry module which can be used to keep track of pytket usage and will provide usage analytics and error reporting at a later date. Telemetry is disabled by default.

- [Telemetry details](https://github.com/CQCL/pytket#telemetry)
- [Privacy policy](https://cqcl.github.io/pytket/build/html/telemetry_data_policy.html)

List of known telemetry channels:

#### Diagnostic data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Once a user has opted in to telemetry they will be assigned a telemetry ID by making an HTTP request to a CQC server with some information about their system. The telemetry feature will not collect any Personally Identifiable Information (PII).

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                       |
| ------- | ------------------------------------------ |
| Linux   | `$HOME/.config/pytket/config.json`         |
| macOS   | `$HOME/.config/pytket/config.json`         |
| Windows | `%USERPROFILE%\.config\pytket\config.json` |

###### Content

```json
{
  "enable_telemetry": false
}
```

### [REST API Fuzz Testing (RAFT, archived)](https://github.com/microsoft/rest-api-fuzz-testing)

> By default, we collect anonymous usage data from your RAFT instance, which helps us understand how users use RAFT and the problems they experience, which in turn, helps us improve the quality of the offering over time.

- [Telemetry details](https://github.com/microsoft/rest-api-fuzz-testing/blob/main/docs/how-to-deploy.md)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### [Usage data](https://github.com/microsoft/rest-api-fuzz-testing/blob/main/docs/how-to-deploy.md)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable metrics in config file](https://github.com/microsoft/rest-api-fuzz-testing/blob/main/docs/how-to-deploy.md)

    > In the CLI defaults.json file, set `metricsOptIn` to `false` before deploying the service.

2. [Disable metrics in the service deployment](https://github.com/microsoft/rest-api-fuzz-testing/blob/main/docs/how-to-deploy.md)

    > Set `metricsOptIn` to `false` in the self-hosted service deployment configuration.

### [Rasa Open Source 3.x](https://rasa.com/)

> Rasa uses telemetry to report anonymous usage information. This information is essential to help improve Rasa Open Source for all users.

- [Telemetry details](https://legacy-docs-oss.rasa.com/docs/rasa/telemetry/telemetry/)
- [Privacy policy](https://rasa.com/privacy-policy/)

List of known telemetry channels:

#### [Usage data](https://legacy-docs-oss.rasa.com/docs/rasa/telemetry/telemetry/)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
RASA_TELEMETRY_ENABLED=false
```

##### 2. Run command

###### Scope: 👤 User

```shell
rasa telemetry disable
```

### [Rasa Pro](https://rasa.com/)

> Rasa Pro gathers telemetry usage data about deployed assistants and the runtime environment.

- [Telemetry details](https://rasa.com/docs/reference/telemetry)
- [Privacy policy](https://rasa.com/privacy-policy/)

List of known telemetry channels:

#### [Usage data](https://rasa.com/docs/reference/telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> These opt-out methods do not apply to Rasa Developer Edition licenses, where telemetry cannot be disabled.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
RASA_TELEMETRY_ENABLED=false
```

##### 2. Run command

###### Scope: 👤 User

```shell
rasa telemetry disable
```

### [react-admin](https://marmelab.com/react-admin/)

> In production, react-admin applications send an anonymous request on mount to a telemetry server operated by marmelab.

- [Telemetry details](https://marmelab.com/react-admin/Admin.html#disabletelemetry)
- [Privacy policy](https://marmelab.com/en/legal)

List of known telemetry channels:

#### Domain stats

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Domain stats | via code](https://marmelab.com/react-admin/Admin.html#disabletelemetry)

    > You can opt out of telemetry by simply adding `disableTelemetry` to the `<Admin>` component:
    >  ```js
    > // in src/App.js
    > import * as React from "react";
    > import { Admin } from 'react-admin';
    > 
    > const App = () => (
    >     <Admin disableTelemetry>
    >         // ...
    >     </Admin>
    > );
    > ```

### [React Native for Windows + macOS](https://microsoft.github.io/react-native-windows/)

> Some build-time tools will send telemetry to Microsoft by default. No telemetry is collected or transmitted in the final app.

- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [react-native-windows/cli | Using commandline flag](https://github.com/microsoft/react-native-windows/blob/master/packages/@react-native-windows/cli/README.md)

    > Provide `--no-telemetry` flag.

2. [react-native-windows-init | Using commandline flag](https://github.com/microsoft/react-native-windows/blob/master/packages/react-native-windows-init/README.md)

    > Provide `--no-telemetry` flag.

### [ReportPortal (JS client)](https://github.com/reportportal/client-javascript)

> ReportPortal collects only information about agent name and version. This information is sent to Google analytics on the launch start.

- [Telemetry details](https://github.com/reportportal/client-javascript/blob/master/README.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
REPORTPORTAL_CLIENT_JS_NO_ANALYTICS=true
```

### [ReportPortal Pytest plugin](https://github.com/reportportal/agent-python-pytest)

> The ReportPortal Python client sends an event to Google Analytics after a successful test launch, including the agent name, client version and Python version.

- [Telemetry details](https://github.com/reportportal/client-Python/blob/master/reportportal_client/_internal/services/statistics.py#L51-L98)
- Privacy policy: ❌

List of known telemetry channels:

#### [Google Analytics launch metadata](https://github.com/reportportal/client-Python/blob/master/reportportal_client/client.py#L745-L746)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
AGENT_NO_ANALYTICS=1
```

### [RESTler](https://github.com/microsoft/restler-fuzzer)

> RESTler collects telemetry in order to understand usage and prioritize improvements.

- [Telemetry details](https://github.com/microsoft/restler-fuzzer/blob/main/docs/user-guide/Telemetry.md)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### [Usage data](https://github.com/microsoft/restler-fuzzer/blob/main/docs/user-guide/Telemetry.md)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
RESTLER_TELEMETRY_OPTOUT=1
```

### [Rockset CLI](https://rockset.com/)

> The Rockset CLI includes a telemetry feature that collects some usage data. This feature is enabled by default. We never log any sensitive data, query text, or query result data.

- [Telemetry details](https://github.com/rockset/rockset-js/blob/master/packages/cli/README.md#telemetry)
- [Privacy policy](https://rockset.com/legal/privacy-policy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
ROCKSET_CLI_TELEMETRY_OPTOUT=1
```

### [Testim Root Cause](https://github.com/testimio/root-cause)

> As part of an incubating feature, we are collection some basic telemetry & usage statistics.

- [Telemetry details](https://github.com/testimio/root-cause/blob/main/docs/failure-suggestions-telemetry.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
SUGGESTIONS_OPT_OUT=ANY_VALUE
```

### [Rover CLI](https://www.apollographql.com/docs/rover/)

> By default, Rover collects some anonymous usage data to help us improve the tool.

- [Telemetry details](https://www.apollographql.com/docs/rover/privacy/)
- [Privacy policy](https://www.apollographql.com/Apollo-Privacy-Policy.pdf)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
APOLLO_TELEMETRY_DISABLED=1
```

### [Salto CLI](https://www.salto.io/)

> Telemetry refers to the collection of non personally identifiable data. The data is being used to improve the product's performance, as well as detect bugs and issues.

- [Telemetry details](https://github.com/salto-io/salto/blob/master/docs/telemetry.md)
- [Privacy policy](https://www.salto.io/privacy-policy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
SALTO_TELEMETRY_DISABLE=1
```

##### 2. Edit config file (plaintext)

###### Scope: 👤 User

| OS      | Path                                            |
| ------- | ----------------------------------------------- |
| Linux   | `$HOME/.salto/salto.config/config.nacl`         |
| macOS   | `$HOME/.salto/salto.config/config.nacl`         |
| Windows | `%USERPROFILE%\.salto\salto.config\config.nacl` |

###### Content

```none
AppConfig:
    telemetry: false
```

### [Serverless Framework 4](https://www.serverless.com/framework/)

> Serverless Framework 4 sends minimal license-compliance telemetry. The separate Dashboard observability integration can be disabled.

- [Telemetry details](https://www.serverless.com/security)
- [Privacy policy](https://app.serverless.com/legal/privacy)

List of known telemetry channels:

#### License telemetry

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> License-compliance telemetry may still be sent without Dashboard integration. No generally applicable opt-out is documented.

#### [Dashboard observability](https://www.serverless.com/framework/docs/guides/dashboard/monitoring)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable function observability](https://www.serverless.com/framework/docs/guides/dashboard/monitoring)

    > Set `stages.default.observability: false` in serverless.yml. Specify stage overrides only if desired. This does not disable Framework license telemetry.

### [Serverless Framework 3 and earlier](https://www.serverless.com/)

> Earlier Serverless Framework CLI versions collect anonymous usage statistics. These controls do not establish an opt-out for v4 license telemetry.

- [Telemetry details](https://github.com/serverless/serverless/blob/18d4d69eb3b1220814ab031690b6ef899280a93a/lib/utils/telemetry/are-disabled.js)
- [Privacy policy](https://app.serverless.com/legal/privacy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
SLS_TELEMETRY_DISABLED=1
```

##### 2. Run command

###### Scope: 👤 User

```shell
serverless slstats --disable
```

#### [Usage data (alternate environment variable)](https://github.com/serverless/serverless/blob/18d4d69eb3b1220814ab031690b6ef899280a93a/lib/utils/telemetry/are-disabled.js#L5-L9)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
SLS_TRACKING_DISABLED=1
```

### [Salesforce CLI (sf)](https://github.com/forcedotcom/cli)

> Salesforce collects usage data and metrics (telemetry) to help improve Salesforce CLI. We collect anonymous information related to the use of the CLI and plug-ins, such as which commands and parameters were run, and performance and error data.

- [Telemetry details](https://github.com/forcedotcom/sfdx-core/blob/31fc950dd3fea9696d15e28ad944f07a08349e60/src/config/envVars.ts)
- [Privacy policy](https://www.salesforce.com/company/privacy/)

List of known telemetry channels:

#### Usage and error telemetry

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
SF_DISABLE_TELEMETRY=true
```

### [Salesforce DX CLI (legacy sfdx)](https://github.com/forcedotcom/cli)

> Salesforce collects usage data and metrics (telemetry) to help improve Salesforce CLI. We collect anonymous information related to the use of the CLI and plug-ins, such as which commands and parameters were run, and performance and error data.

- [Telemetry details](https://github.com/forcedotcom/sfdx-core/blob/31fc950dd3fea9696d15e28ad944f07a08349e60/src/config/envVars.ts)
- [Privacy policy](https://www.salesforce.com/company/privacy/)

List of known telemetry channels:

#### Usage data (legacy sfdx CLI)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
SFDX_DISABLE_TELEMETRY=true
```

##### 2. Run command

###### Scope: 👤 User

```shell
sfdx config:set disableTelemetry=true --global
```

### [SKU](https://github.com/seek-oss/sku)

> To help us improve sku, please install our private telemetry package that gives us insights on usage, errors and performance.

- [Telemetry details](https://github.com/seek-oss/sku/pull/495)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
SKU_TELEMETRY=false
```

### [Stencil](https://stenciljs.com/)

> As of version 2.7.0, Stencil collects anonymous telemetry data about usage of our command line interface.

- [Telemetry details](https://stenciljs.com/docs/telemetry)
- [Privacy policy](https://ionic.io/privacy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
npx stencil telemetry off
```

### [Strapi](https://strapi.io/)

> Strapi contains a feature in which anonymous and otherwise non-sensitive data is collected. This data is collectively aggregated for all our users, which when taken together give us a better global understanding of how users are interacting and using Strapi.

- [Telemetry details](https://docs.strapi.io/cms/usage-information)
- [Privacy policy](https://strapi.io/privacy)

List of known telemetry channels:

#### [Usage data](https://docs.strapi.io/cms/usage-information)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
STRAPI_TELEMETRY_DISABLED=true
```

##### 2. Visit link(s) for more details

1. [Disable project telemetry in Strapi 5](https://docs.strapi.io/cms/usage-information)

    > Run `strapi telemetry:disable`, or set `strapi.telemetryDisabled` to true in package.json.

#### [Update notifications (Strapi v4 and earlier)](https://docs-v5.strapi.io/cms/migration/v4-to-v5/breaking-changes/removed-support-for-some-env-options)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> STRAPI_DISABLE_UPDATE_NOTIFICATION is not supported in Strapi 5.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
STRAPI_DISABLE_UPDATE_NOTIFICATION=true
```

#### Update notifications (Strapi 5)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable Strapi 5 update notifications](https://docs-v5.strapi.io/cms/migration/v4-to-v5/breaking-changes/removed-support-for-some-env-options)

    > Set `logger.updates.enabled` to `false` in config/server.js.

### [Tuist](https://tuist.io/)

> Tuist sends some anonymous analytics events to track the usage of the tool.

- [Telemetry details](https://docs.tuist.io/guides/stats/)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
TUIST_STATS_OPT_OUT=1
```

### [TYPO3](https://typo3.org/)

> Since TYPO3 CMS 6.2, the Install Tool allows integrators to update the TYPO3 Core with a click of a button.

- Privacy policy: ❌

List of known telemetry channels:

#### [Core updater (classic installations)](https://docs.typo3.org/m/typo3/reference-coreapi/13.4/en-us/Administration/Upgrade/Legacy/Index.html)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> Disable the Core Updater for classic non-Composer installations. Composer installations already have this updater disabled.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
TYPO3_DISABLE_CORE_UPDATER=1
```

#### [Core updater (Apache compatibility)](https://forge.typo3.org/issues/53188)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> Using Apache `mod_rewrite` in certain setups makes environment variables from original requests available in the target request as `REDIRECT_<envvar>`.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
REDIRECT_TYPO3_DISABLE_CORE_UPDATER=1
```

### [vstest](https://github.com/microsoft/vstest/)

> VSTest does not send its command telemetry by default. Collection requires VSTEST_TELEMETRY_OPTEDIN=1.

- [Telemetry details](https://github.com/Microsoft/vstest-docs/blob/main/RFCs/0015-Telemetry.md)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### [Usage data](https://github.com/microsoft/vstest/blob/main/src/vstest.console/TestPlatformHelpers/TestRequestManager.cs)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
VSTEST_TELEMETRY_OPTEDIN=0
```

### [VueDX](https://github.com/znck/vue-developer-experience)

> This package contains telemetry and submits various actions to Sentry.io.

- [Telemetry details](https://github.com/znck/vue-developer-experience)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
VUEDX_TELEMETRY=off
```

### [WAPM CLI (historical alpha)](https://wasmer.io/)

> During the alpha, telemetry (specifically error logging to Sentry) is enabled by default in the WAPM CLI. We send and record information such as IP address, operating system name and version, and the error/panic message.

- [Telemetry details](https://github.com/wasmerio/old-docs.wasmer.io/blob/master/ecosystem/wapm/cli.md)
- Privacy policy: ❌

List of known telemetry channels:

#### [Sentry error logging](https://github.com/wasmerio/old-docs.wasmer.io/blob/master/ecosystem/wapm/cli.md)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
wapm config set telemetry.enabled false
```

### [Warp](https://www.warp.dev)

> Warp offers separate usage telemetry and crash reporting privacy controls.

- [Telemetry details](https://docs.warp.dev/support-and-community/privacy-and-security/privacy)
- [Privacy policy](https://www.warp.dev/privacy)

List of known telemetry channels:

#### Usage analytics

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable usage analytics](https://docs.warp.dev/support-and-community/privacy-and-security/privacy)

    > In Warp Settings > Privacy, turn off Help improve Warp.

#### Crash reporting

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable crash reports](https://docs.warp.dev/support-and-community/privacy-and-security/privacy)

    > In Warp Settings > Privacy, turn off Send crash reports.

### [webhint](https://webhint.io/)

> At the end of the second run webhint we will ask if you want to send limited usage information to help us to build a better product.

- [Telemetry details](https://webhint.io/docs/user-guide/telemetry/summary/)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
HINT_TELEMETRY=off
```

##### 2. Run command

###### Scope: 👤 User

```shell
hint --telemetry=off
```

### [Webiny 5](https://www.webiny.com/)

> By default, Webiny collects anonymous usage information, which is exclusively used for improving the product and understanding usage patterns.

- [Telemetry details](https://www.webiny.com/docs/5.x/core-development-concepts/basics/webiny-cli)
- [Privacy policy](https://www.webiny.com/privacy-policy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
yarn webiny disable-telemetry
```

### [Webiny (before v5)](https://www.webiny.com/)

> By default, Webiny collects anonymous usage information, which is exclusively used for improving the product and understanding usage patterns.

- [Telemetry details](https://www.webiny.com/telemetry/)
- [Privacy policy](https://www.webiny.com/privacy-policy)

List of known telemetry channels:

#### [Usage data (legacy frontend)](https://raw.githubusercontent.com/webiny/webiny-js/0240c2000d1743160c601ae4ce40dd2f949d4d07/packages/telemetry/react.js)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

> For legacy React frontends, set REACT_APP_WEBINY_TELEMETRY=false at frontend build time. This is not a current Webiny CLI or backend-wide telemetry override.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
REACT_APP_WEBINY_TELEMETRY=false
```

#### [Usage data (legacy CLI)](https://unpkg.com/@webiny/cli@3.2.0/cli.js)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> The 3.2.0 CLI supports disable-tracking and enable-tracking. Newer versions use disable-telemetry.

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
yarn webiny disable-tracking
```

### [Yarn 2](https://yarnpkg.com/)

> Data are sent via batches, roughly every seven days. This prevents us from tracking your usage with a too high granularity, leaving us only the most useful information to do our job efficiently.

- [Telemetry details](https://yarnpkg.com/advanced/telemetry)
- Privacy policy: ❌

List of known telemetry channels:

#### [Usage data](https://yarnpkg.com/advanced/telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
YARN_ENABLE_TELEMETRY=0
```

##### 2. Run command

###### Scope: 👤 User

```shell
yarn config set --home enableTelemetry 0
```

#### [Usage data (per-project)](https://yarnpkg.com/advanced/telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable per-project usage data reporting](https://yarnpkg.com/advanced/telemetry#how-can-i-disable-it)

    > To disable it on a project (including for anyone who would clone it), run: yarn config set enableTelemetry 0

## DevOps

### [AutomatedLab](https://github.com/AutomatedLab/AutomatedLab)

> AutomatedLab telemetry is opt-in from version 5.0. Users are asked whether to share telemetry data.

- [Telemetry details](https://github.com/AutomatedLab/AutomatedLab/blob/develop/Help/Wiki/About/telemetry.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> On Windows the commands set a machine-wide value, on Unix they write telemetry marker files.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
AUTOMATEDLAB_TELEMETRY_OPTIN=0
```

##### 2. Run command

###### Scope: 💻 Machine

| OS      | Command                                                                                                                                                                  |
| ------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Windows | `powershell -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "Import-Module AutomatedLab -ErrorAction Stop ; Disable-LabTelemetry -ErrorAction Stop"` |

###### Scope: 👤 User

| OS    | Command                                                                                                                                                            |
| ----- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Linux | `pwsh -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "Import-Module AutomatedLab -ErrorAction Stop ; Disable-LabTelemetry -ErrorAction Stop"` |
| macOS | `pwsh -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "Import-Module AutomatedLab -ErrorAction Stop ; Disable-LabTelemetry -ErrorAction Stop"` |

### [AutomatedLab (legacy)](https://github.com/AutomatedLab/AutomatedLab)

> Older AutomatedLab implementations used AUTOMATEDLAB_TELEMETRY_OPTOUT to control telemetry. The exact version range is unconfirmed.

- [Telemetry details](https://github.com/AutomatedLab/AutomatedLab/blob/develop/Help/Wiki/About/telemetry.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
AUTOMATEDLAB_TELEMETRY_OPTOUT=1
```

### [AutoSPInstaller Online](https://github.com/IvanJosipovic/AutoSPInstallerOnline)

> Telemetry is disabled by default

- [Privacy policy](https://autospinstaller.com/Privacy)

List of known telemetry channels:

#### [Usage data](https://github.com/IvanJosipovic/AutoSPInstallerOnline/blob/3b4d0e3a7220632a00e36194ce540b8b34e9ed18/AutoSPInstaller.Core/Startup.cs#L36)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DisableTelemetry=True
```

### [Batect](https://www.batect.dev/)

> Since version 0.85.0, Batect no longer collects in-app telemetry. Batect also provides an update check.

- [Telemetry details](https://www.batect.dev/privacy/)
- [Privacy policy](https://www.batect.dev/privacy/)

List of known telemetry channels:

#### [Update check](https://www.batect.dev/privacy/)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> Batect checks for updated versions and displays a reminder to the user if a newer version is available. It automatically checks for updates at most once every 36 hours.

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable update check](https://www.batect.dev/docs/reference/cli/#--no-update-notification)

    > Passing this flag will disable both the update check and notification: `--no-update-notification`.

### [Batect (before 0.85.0)](https://www.batect.dev/)

> Before version 0.85.0, Batect collected anonymous environment, usage and performance information during execution.

- [Telemetry details](https://www.batect.dev/privacy/)
- [Privacy policy](https://www.batect.dev/privacy/)

List of known telemetry channels:

#### Usage data (before v0.85.0)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
BATECT_ENABLE_TELEMETRY=false
```

##### 2. Run command

###### Scope: 👤 User

```shell
batect --permanently-disable-telemetry
```

##### 3. Visit link(s) for more details

1. [Disable telemetry collection by blocking network access to telemetry host.](https://www.batect.dev/privacy/#how-to-opt-out-4)

    > If you wish to block telemetry data uploads at the network level, block access to `api.abacus.batect.dev`.
    > Note that the IP address of this host name can change at any time, so it is best to block the host name, not the IP address.

2. [Disable telemetry for an older project](https://www.batect.dev/docs/reference/config/)

    > Set `forbid_telemetry: true` in batect.yml to prevent telemetry for that project.

#### Usage data (per-invocation) (before v0.85.0)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable telemetry collection or uploading for a single invocation.](https://www.batect.dev/docs/reference/cli/)

    > If you would like to disable telemetry collection or uploading for a single invocation, pass the --no-telemetry flag, for example: ./batect --no-telemetry the-task

#### [Update check](https://www.batect.dev/privacy/)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> Batect checks for updated versions and displays a reminder to the user if a newer version is available. It automatically checks for updates at most once every 36 hours.

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable update check](https://www.batect.dev/docs/reference/cli/#--no-update-notification)

    > Passing this flag will disable both the update check and notification: `--no-update-notification`.

### [Chef Automate](https://docs.chef.io/automate/)

> Users of this Chef Automate server may elect to share user-anonymized usage data with Chef Software, Inc. Chef uses this shared data to improve Chef Automate.

- [Telemetry details](https://docs.chef.io/automate/telemetry/)
- [Privacy policy](https://www.chef.io/privacy-policy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Apply server-side telemetry configuration](https://docs.chef.io/automate/telemetry/)

    > Apply the modified TOML file with `chef-automate config patch configuration.toml`.

2. [Individual user configuration](https://docs.chef.io/automate/telemetry/)

    > Individual users can opt out of telemetry by unchecking the telemetry box on the welcome pop-up the first time they log into Automate. To opt out of telemetry at any later point in time, navigate to the profile icon, select “About Chef Automate” from the drop-down, and uncheck the telemetry checkbox.

##### 2. Edit config file (TOML)

###### Scope: 💻 Machine

Path: `configuration.toml`

###### Content

```toml
[license_control.v1.sys.telemetry]
opt_out = true
```

### [Chef Workstation](https://docs.chef.io/workstation/)

> In order to continually improve Chef Workstation, we collect information to help us identify bugs and understand how people interact with Chef Workstation.

- [Telemetry details](https://docs.chef.io/workstation/25/privacy/)
- [Privacy policy](https://www.chef.io/privacy-policy/)

List of known telemetry channels:

#### [Usage data](https://docs.chef.io/workstation/25/privacy/#opting-out)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CHEF_TELEMETRY_OPT_OUT=1
```

##### 2. Edit config file (TOML)

###### Scope: 👤 User

| OS      | Path                                          |
| ------- | --------------------------------------------- |
| Linux   | `$HOME/.chef-workstation/config.toml`         |
| macOS   | `$HOME/.chef-workstation/config.toml`         |
| Windows | `%USERPROFILE%\.chef-workstation\config.toml` |

###### Content

```toml
[telemetry]
enabled=false
```

#### [Update check](https://docs.chef.io/workstation/25/tools/chef-workstation-app/)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (TOML)

###### Scope: 👤 User

| OS      | Path                                          |
| ------- | --------------------------------------------- |
| Linux   | `$HOME/.chef-workstation/config.toml`         |
| macOS   | `$HOME/.chef-workstation/config.toml`         |
| Windows | `%USERPROFILE%\.chef-workstation\config.toml` |

###### Content

```toml
[updates]
enable=false
```

### [Consul](https://www.consul.io/)

> Consul makes use of a HashiCorp service called Checkpoint which is used to check for updates and critical security bulletins.

- [Telemetry details](https://developer.hashicorp.com/consul/docs/reference/agent/configuration-file/general#disable_update_check)
- [Privacy policy](https://hashicorp.com/privacy)

List of known telemetry channels:

#### [Update check](https://developer.hashicorp.com/consul/docs/reference/agent/configuration-file/general#disable_update_check)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> Disables automatic checking for security bulletins and new version releases. This is disabled in Consul Enterprise.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CHECKPOINT_DISABLE=ANY_VALUE
```

##### 2. Visit link(s) for more details

1. [Disable agent update checks](https://developer.hashicorp.com/consul/docs/reference/agent/configuration-file/general#disable_update_check)

    > Set `disable_update_check` to `true` in the Consul agent's configuration.

#### [Update check signature](https://developer.hashicorp.com/consul/docs/reference/agent/configuration-file/general#disable_anonymous_signature)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> Disables providing an anonymous signature for de-duplication with the update check

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Suppress the anonymous signature](https://developer.hashicorp.com/consul/docs/reference/agent/configuration-file/general#disable_anonymous_signature)

    > Set `disable_anonymous_signature` to `true` in the Consul agent's configuration.

### [Dagger](https://dagger.io/)

> By default, the dagger CLI sends anonymized telemetry to dagger.io

- [Telemetry details](https://docs.dagger.io/1218/cli-telemetry)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DO_NOT_TRACK=1
```

### [decK](https://github.com/Kong/deck)

> decK collects anonymized data to track feature adoption.

- [Telemetry details](https://docs.konghq.com/deck/commands/#analytics)
- [Privacy policy](http://konghq.com/privacy/)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DECK_ANALYTICS=off
```

### [Earthly](https://earthly.dev/)

> By default, Earthly collects anonymized data which we use for measuring performance of the earthly command.

- [Telemetry details](https://docs.earthly.dev/docs/misc/data-collection)
- [Privacy policy](https://earthly.dev/privacy-policy)

List of known telemetry channels:

#### [Usage data](https://github.com/earthly/earthly/blob/main/CHANGELOG.md#v0518---2021-07-08)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Disable usage data reporting

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
EARTHLY_DISABLE_ANALYTICS=1
```

##### 2. Edit config file (YAML)

###### Scope: 👤 User

| OS      | Path                                |
| ------- | ----------------------------------- |
| Linux   | `$HOME/.earthly/config.yml`         |
| macOS   | `$HOME/.earthly/config.yml`         |
| Windows | `%USERPROFILE%\.earthly\config.yml` |

###### Content

```yaml
global:
  disable_analytics: true
```

### [F5 BIG-IP Terraform provider](https://registry.terraform.io/providers/F5Networks/bigip/latest/docs)

> The F5 BIG-IP provider gathers non-identifiable usage data for the purposes of improving the product as outlined in the end user license agreement for BIG-IP.

- [Telemetry details](https://registry.terraform.io/providers/F5Networks/bigip/latest/docs#note)
- [Privacy policy](https://www.f5.com/company/policies/privacy-policy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
TEEM_DISABLE=true
```

### [F5 CLI](https://clouddocs.f5.com/sdk/f5-cli/)

> F5 collects non-personal telemetry data to help improve the CLI.

- [Telemetry details](https://clouddocs.f5.com/sdk/f5-cli/examples/faq.html)
- [Privacy policy](https://www.f5.com/company/policies/privacy-policy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
F5_ALLOW_TELEMETRY=false
```

### [Infracost](https://www.infracost.io/)

> When using a self-hosted Cloud Pricing API, Infracost CLI will send telemetry data.

- [Privacy policy](https://www.infracost.io/docs/privacy-policy)

List of known telemetry channels:

#### [Usage data](https://www.infracost.io/docs/integrations/environment_variables/#infracost_self_hosted_telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Opt-out of telemetry when using a self-hosted Cloud Pricing API.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
INFRACOST_SELF_HOSTED_TELEMETRY=false
```

#### [Update check](https://www.infracost.io/docs/integrations/environment_variables/#infracost_skip_update_check)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> Skip the Infracost update check.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
INFRACOST_SKIP_UPDATE_CHECK=true
```

### [k0s](https://k0sproject.io/)

> To improve the end-user experience k0s is configured by default to collect telemetry data from clusters and send it to the k0s development team.

- [Telemetry details](https://docs.k0sproject.io/v1.22.2+k0s.0/configuration/#spectelemetry)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable usage data reporting](https://docs.k0sproject.io/v1.22.2+k0s.0/configuration/#spectelemetry)

    > To disable the telemetry function, change the enabled setting to `false`:
    >  ```yaml
    > spec:
    >     telemetry:
    >       enabled: false
    > ```

### [KICS](https://kics.io/)

> Kics is using Sentry's application monitoring platform for crash reports collection: https://sentry.io/

- [Telemetry details](https://github.com/Checkmarx/kics/blob/master/docs/commands.md)
- Privacy policy: ❌

List of known telemetry channels:

#### [Crash reporting](https://github.com/Checkmarx/kics/issues/3876)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DISABLE_CRASH_REPORT=0
```

#### [Usage data (legacy versions)](https://github.com/Checkmarx/kics/issues/3876)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
KICS_COLLECT_TELEMETRY=0
```

### [kPow](https://kpow.io/)

> The kPow UI records product usage with Google Analytics. We receive the standard Google Analytics data set (page views, location, etc). We also receive a small number of custom events when you take user action (topic-create, topic-delete, sample-topic, etc).

- [Telemetry details](https://docs.factorhouse.io/reference/data-collection)
- [Privacy policy](https://factorhouse.io/privacy)

List of known telemetry channels:

#### [Usage data](https://docs.factorhouse.io/reference/data-collection)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Set ALLOW_UI_ANALYTICS=false to disable Kpow UI analytics in supported licensed deployments.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
ALLOW_UI_ANALYTICS=false
```

### [kubeapt](https://github.com/twosson/kubeapt)

> The software may collect information about you and your use of the software.

- [Telemetry details](https://github.com/twosson/kubeapt#environment-variables)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DASH_DISABLE_TELEMETRY=ANY_VALUE
```

### [MSLab](https://github.com/microsoft/MSLab)

> The software may collect information about you and your use of the software and send it to Microsoft. Microsoft may use this information to provide services and improve our products and services.

- [Telemetry details](https://github.com/microsoft/MSLab/blob/master/Docs/mslab-telemetry.md)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
MSLAB_TELEMETRY_LEVEL=None
```

### [Nuke](https://nuke.build/)

> As an effort to improve NUKE and to provide you with a better and more tailored experience, we include a telemetry feature that collects anonymous usage data and enables us to make more informed decisions for the future development.

- [Telemetry details](https://nuke.build/docs/getting-started/telemetry.html)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
NUKE_TELEMETRY_OPTOUT=1
```

### [OpenVZ](https://openvz.org/)

> vzstats is a tool to gather OpenVZ usage statistics.

- [Telemetry details](https://wiki.openvz.org/Vzstats)
- [Privacy policy](https://wiki.openvz.org/Vzstats#What_about_my_privacy.3F)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable usage data reporting](https://wiki.openvz.org/Vzstats#How_to_opt-out)

    > You can completely disable vzstats client on a machine by executing the following command:
    > ```shell
    > mkdir -p /etc/vz
    > touch /etc/vz/vzstats-disable
    > ```

### [Packer](https://www.packer.io/)

> When Packer is invoked it sometimes calls out to checkpoint.hashicorp.com to look for new versions of Packer.

- [Telemetry details](https://www.packer.io/docs/other/environment-variables.html#checkpoint_disable)
- [Privacy policy](https://hashicorp.com/privacy)

List of known telemetry channels:

#### Update check

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CHECKPOINT_DISABLE=1
```

### [PnP PowerShell](https://pnp.github.io/powershell/)

> PnP PowerShell no longer sends usage telemetry as of September 4, 2026. Its update notifications remain configurable.

- [Telemetry details](https://pnp.github.io/powershell/articles/telemetry.html)
- Privacy policy: ❌

List of known telemetry channels:

#### [Update check](https://pnp.github.io/powershell/articles/updatenotifications.html)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> One time per PowerShell session PnP PowerShell will check for new versions when you execute `Connect-PnPOnline`.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
PNPPOWERSHELL_UPDATECHECK=false
```

### [PnP PowerShell (before v3.4.2)](https://pnp.github.io/powershell/)

> Prior to v3.4.2, PnP PowerShell reported cmdlet usage and version information. Telemetry collection ended on September 4, 2026.

- [Telemetry details](https://pnp.github.io/powershell/articles/telemetry.html)
- Privacy policy: ❌

List of known telemetry channels:

#### [Usage data](https://pnp.github.io/powershell/articles/telemetry.html)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
PNPPOWERSHELL_DISABLETELEMETRY=true
```

##### 2. Run command

###### Scope: 👤 User

| OS      | Command                                                                                                                                                                                     |
| ------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Other   | `pwsh -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "Import-Module PnP.PowerShell -ErrorAction Stop ; Disable-PnPPowerShellTelemetry -Force -ErrorAction Stop"`       |
| Windows | `powershell -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "Import-Module PnP.PowerShell -ErrorAction Stop ; Disable-PnPPowerShellTelemetry -Force -ErrorAction Stop"` |

### [Pulumi](https://www.pulumi.com/)

> Pulumi tries to access pulumi.com to get the latest version.

- [Telemetry details](https://www.pulumi.com/docs/reference/cli/environment-variables/)
- Privacy policy: ❌

List of known telemetry channels:

#### Update check

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
PULUMI_SKIP_UPDATE_CHECK=true
```

### [Azure Service Fabric CLI](https://docs.microsoft.com/en-us/azure/service-fabric/service-fabric-sfctl)

> Sfctl telemetry collects command name without parameters provided or their values, sfctl version, OS type, python version, the success or failure of the command, the error message returned.

- [Telemetry details](https://docs.microsoft.com/en-us/azure/service-fabric/service-fabric-sfctl-settings-telemetry)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
sfctl settings telemetry set_telemetry --off
```

### [Skaffold](https://skaffold.dev/)

> To help prioritize features and work on improving Skaffold, we collect anonymized Skaffold usage data. Usage data does not include any argument values or personal information.

- [Telemetry details](https://skaffold.dev/docs/resources/telemetry/)
- [Privacy policy](https://policies.google.com/privacy)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Run command

###### Scope: 👤 User

```shell
skaffold config set --global collect-metrics false
```

### [Telepresence](https://www.telepresence.io/)

> Telepresence collects some basic information about its users so it can send important client notices, such as new version availability and security bulletins. We also use the information to aggregate basic usage analytics anonymously.

- [Telemetry details](https://github.com/telepresenceio/telepresence#usage-reporting)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
SCOUT_DISABLE=1
```

### [Terraform](https://www.terraform.io/)

> The Terraform CLI commands interact with the HashiCorp service Checkpoint to check for the availability of new versions and for critical security bulletins about the current version.

- [Telemetry details](https://www.terraform.io/docs/commands/index.html#upgrade-and-security-bulletin-checks)
- [Privacy policy](https://hashicorp.com/privacy)

List of known telemetry channels:

#### [Update check](https://www.terraform.io/docs/commands/index.html#disable_checkpoint)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> Disable checkpoint calls entirely.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CHECKPOINT_DISABLE=ANY_VALUE
```

##### 2. Edit config file (plaintext)

###### Scope: 👤 User

| OS      | Path                     |
| ------- | ------------------------ |
| Linux   | `$HOME/.terraformrc`     |
| macOS   | `$HOME/.terraformrc`     |
| Windows | `%APPDATA%\terraform.rc` |

###### Content

```none
disable_checkpoint = true
```

#### [Update check signature](https://www.terraform.io/docs/commands/index.html#disable_checkpoint_signature)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> Disable the use of an anonymous signature in checkpoint requests. This allows Terraform to check for security bulletins but does not send the anonymous signature in these requests.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (plaintext)

###### Scope: 👤 User

| OS      | Path                     |
| ------- | ------------------------ |
| Linux   | `$HOME/.terraformrc`     |
| macOS   | `$HOME/.terraformrc`     |
| Windows | `%APPDATA%\terraform.rc` |

###### Content

```none
disable_checkpoint_signature = true
```

### [Terraform Provider for Azure](https://registry.terraform.io/providers/hashicorp/azurerm/latest)

> If a custom `partner_id` is not specified, Azure provider will send the Terraform Partner ID to Microsoft to facilitate partner resource usage attribution.

- Privacy policy: ❌

List of known telemetry channels:

#### [Usage data](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs#disable_terraform_partner_id)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> if a custom `partner_id` is not specified, Azure provider will send the Terraform Partner ID to Microsoft to facilitate partner resource usage attribution.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
ARM_DISABLE_TERRAFORM_PARTNER_ID=true
```

### [CDK for Terraform (archived)](https://github.com/hashicorp/terraform-cdk)

> CDK for Terraform CLI (cdktf-cli) interacts with a HashiCorp service called Checkpoint to report project metrics such as cdktf version, project language, provider name, platform name, and other details that help guide the project maintainers with feature and roadmap decisions.

- [Telemetry details](https://docs.hashicorp.com/terraform/cdktf/telemetry)
- [Privacy policy](https://hashicorp.com/privacy)

List of known telemetry channels:

#### [Usage data](https://docs.hashicorp.com/terraform/cdktf/telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CHECKPOINT_DISABLE=ANY_VALUE
```

#### Sentry crash reports

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable crash reports](https://docs.hashicorp.com/terraform/cdktf/telemetry)

    > Set `sendCrashReports` to `false` in cdktf.json.

### [Vagrant](https://www.vagrantup.com/)

> Vagrant interacts with HashiCorp services to provide update notifications.

- [Telemetry details](https://www.vagrantup.com/docs/other/environmental-variables)
- [Privacy policy](https://hashicorp.com/privacy)

List of known telemetry channels:

#### [Vagrant update check](https://www.vagrantup.com/docs/other/environmental-variables#vagrant_checkpoint_disable)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> Vagrant does occasional network calls to check whether the version of Vagrant that is running locally is up to date.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
VAGRANT_CHECKPOINT_DISABLE=ANY_VALUE
```

#### [Vagrant box update check](https://www.vagrantup.com/docs/other/environmental-variables#vagrant_box_update_check_disable)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> By default, Vagrant will query the metadata API server to see if a newer box version is available for download.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
VAGRANT_BOX_UPDATE_CHECK_DISABLE=ANY_VALUE
```

### [Weave Net](https://github.com/weaveworks/weave)

> Older Weave Net releases periodically checked Weaveworks servers for new versions. The community v2.8.2 release disables this checkpoint by default.

- [Telemetry details](https://aventer-ug.github.io/weave/install/installing-weave)
- Privacy policy: ❌

List of known telemetry channels:

#### [Update check (before v2.8.2)](https://aventer-ug.github.io/weave/install/installing-weave)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CHECKPOINT_DISABLE=1
```

### [werf](https://werf.io/)

> Werf collects usage data, including command execution and project-related metadata, to guide its development.

- [Telemetry details](https://werf.io/docs/v3/resources/telemetry.html)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Disable usage data reporting

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
WERF_TELEMETRY=0
```

### [WKSctl](https://github.com/weaveworks/wksctl)

> Historical wksctl releases contacted Weaveworks servers to check for available versions. The project is archived.

- Privacy policy: ❌

List of known telemetry channels:

#### Update check

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
CHECKPOINT_DISABLE=1
```

## Drivers

### [NVIDIA drivers](https://www.nvidia.com/en-us/geforce/geforce-experience/)

> Details on your device and network configurations, how you are using our products or services (including the software you are using), and details on how your system is performing, so we can optimize hardware and software configurations.

- [Privacy policy](https://www.nvidia.com/en-us/about-nvidia/privacy-policy/)

List of known telemetry channels:

#### [Diagnostic data](https://www.gamersnexus.net/industry/2672-geforce-experience-data-transfer-analysis)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

> Analyzing GeForce Experience Data Transfers with Packet Monitoring

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [NVCleanstall](https://www.techpowerup.com/nvcleanstall/)

    > Our free software lets you customize the NVIDIA GeForce Driver package by removing components that you don't need (or want).

2. [Disable Nvidia Telemetry](https://github.com/NateShoffner/Disable-Nvidia-Telemetry)

    > Disable Nvidia Telemetry is a utility that allows you to disable the telemetry services Nvidia bundles with their drivers.

## Operating systems

### [Windows 10](https://www.microsoft.com/windows/)

> Microsoft collects Windows diagnostic data to help troubleshoot and secure Windows. Support for Windows 10 22H2 ended on October 14, 2025, except applicable ESU and LTSC arrangements.

- [Telemetry details](https://learn.microsoft.com/en-us/windows/privacy/configure-windows-diagnostic-data-in-your-organization)
- [Privacy policy](https://privacy.microsoft.com/privacystatement)

List of known telemetry channels:

#### [Diagnostic data (Enterprise/Education)](https://learn.microsoft.com/en-us/windows/privacy/configure-windows-diagnostic-data-in-your-organization)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> AllowTelemetry=0 disables optional and required diagnostic data only on Enterprise, Education and Server editions. On Home and Pro, this value selects Required diagnostic data.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set registry key

###### Scope: 💻 Machine

- Path: `HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DataCollection\AllowTelemetry`
- Type: `REG_DWORD`
- Value: `0`

Example:

```shell
reg add HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DataCollection /v AllowTelemetry /d 0 /t REG_DWORD /f
```
#### [Diagnostic data (Required, Home/Pro)](https://learn.microsoft.com/en-us/windows/privacy/configure-windows-diagnostic-data-in-your-organization)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Selects Required diagnostic data instead of Optional on Windows 10 Home/Pro. Required diagnostics are still sent. Required is already the default on Windows 10 1903 and later.

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Set Required diagnostic policy (Home/Pro)](https://learn.microsoft.com/en-us/windows/privacy/configure-windows-diagnostic-data-in-your-organization)

    > On Windows 10 Home/Pro, set HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\DataCollection / AllowTelemetry (REG_DWORD) to 1 to select Required instead of Optional diagnostic data. This does not stop Required data and is not the Enterprise/Education AllowTelemetry=0 setting.

2. [Choose Required diagnostics in Settings](https://support.microsoft.com/en-us/windows/privacy/diagnostics-feedback-and-privacy-in-windows)

    > In Windows 10, open Settings > Privacy > Diagnostics & feedback and turn off Optional diagnostic data. This reduces collection without administrator access unless your organization manages the setting.

#### [Windows diagnostic controls (third-party script)](https://github.com/farag2/Sophia-Script-for-Windows)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ✔            |

> Sophia Script offers separate controls for diagnostic data, the DiagTrack service and error reporting. Some changes affect Windows features. Review the script and choose only the desired actions.

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Sophia Script for Windows 10](https://github.com/farag2/Sophia-Script-for-Windows)

    > Use the Windows 10 version of Sophia Script to review its DiagnosticDataLevel, DiagTrackService and ErrorReporting options. These controls are not a guarantee of zero Windows telemetry.

## Other

### [AccessMap](https://www.accessmap.io/)

> AccessMap tracks website interactions to do research on user interactions and root out bugs.

- [Telemetry details](https://github.com/AccessMap/accessmap/blob/master/README.md#analytics)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
ANALYTICS=no
```

## Shells

### [Oh My Zsh](https://ohmyz.sh/)

> By default, you will be prompted to check for upgrades every few weeks.

- [Telemetry details](https://github.com/ohmyzsh/ohmyzsh/blob/master/README.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Update checks (legacy environment override)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> DISABLE_AUTO_UPDATE remains supported but is deprecated.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
DISABLE_AUTO_UPDATE=true
```

##### 2. Visit link(s) for more details

1. [Disable updates with zstyle](https://github.com/ohmyzsh/ohmyzsh/blob/master/README.md)

    > Add `zstyle ':omz:update' mode disabled` before sourcing Oh My Zsh in .zshrc.

### [PowerShell Core](https://github.com/powershell/powershell)

> PowerShell Core sends basic telemetry data to Microsoft and queries an online service to determine if a newer version is available.

- [Privacy policy](https://privacy.microsoft.com/privacystatement)

List of known telemetry channels:

#### [Usage data](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_telemetry?view=powershell-7.6)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> PowerShell sends basic telemetry data to Microsoft. This data allows us to better understand the environments where PowerShell is used and enables us to prioritize new features and fixes.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
POWERSHELL_TELEMETRY_OPTOUT=1
```

##### 2. Visit link(s) for more details

1. [Disable early PowerShell Core 6.0 preview telemetry (historical file)](https://github.com/PowerShell/PowerShell/blob/v6.0.0-beta.1/CHANGELOG.md)

    > On early PowerShell Core 6.0 prereleases containing DELETE_ME_TO_DISABLE_CONSOLEHOST_TELEMETRY in $PSHome, delete that file to disable ConsoleHost telemetry. Do not create it. This mechanism was removed in later PowerShell releases; use POWERSHELL_TELEMETRY_OPTOUT instead.

#### [Update check](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_update_notifications?view=powershell-7.6)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ✔            | ❌            |

> PowerShell uses update notifications to alert users to the existence of updates to PowerShell. Once per day, PowerShell queries an online service to determine if a newer version is available.

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
POWERSHELL_UPDATECHECK=Off
```

## VSCode extension

### [Azure Application Insights (VSCode)](https://marketplace.visualstudio.com/items?itemName=VisualStudioOnlineApplicationInsights.application-insights)

> The software may collect information about you and your use of the software and send it to Microsoft.

- [Telemetry details](https://github.com/microsoft/applicationinsights-vscode/blob/master/README.md#privacy-statement)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Set environment variable

###### Scope: ⧉ Process

```none
AITOOLSVSCODE_DISABLETELEMETRY=ANY_VALUE
```

### [docs-yaml (VSCode)](https://marketplace.visualstudio.com/items?itemName=docsmsft.docs-yaml)

> The software may collect information about you and your use of the software and send it to Microsoft.

- [Telemetry details](https://github.com/microsoft/docs-yaml/blob/main/PRIVACY.md)
- [Privacy policy](https://privacy.microsoft.com/en-us/privacystatement)

List of known telemetry channels:

#### Usage data and error reports

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ❌        | ✔          | ❌            | ✔            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "docsYaml.telemetry.enableTelemetry": false
}
```

##### 2. Visit link(s) for more details

1. [Usage data](https://github.com/microsoft/docs-yaml/blob/main/PRIVACY.md)

    > Follow the steps below to disable data collection:
    > 
    > 1. In Visual Studio Code: _File_ > _Preferences_ > _Settings_
    > 1. Navigate to _Extensions_ > _Docs Yaml_
    > 1. Uncheck _Enable usage data and errors to be sent to an online service._

### [ESP-IDF (VSCode)](https://marketplace.visualstudio.com/items?itemName=espressif.esp-idf-extension)

> We collect telemetry data, from vscode extension which is used to help understand how to improve the extension. For example, this usage data helps to debug issues, such as slow start-up times, and to prioritize new features.

- [Telemetry details](https://github.com/espressif/vscode-esp-idf-extension/blob/master/docs/TELEMETRY.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "idf.telemetry": false
}
```

### [JavaScript debugger (VSCode)](https://marketplace.visualstudio.com/items?itemName=ms-vscode.js-debug)

> The JavaScript debugger follows VS Code's telemetry settings.

- [Telemetry details](https://code.visualstudio.com/docs/configure/telemetry)
- Privacy policy: ❌

List of known telemetry channels:

#### [Usage data](https://code.visualstudio.com/docs/configure/telemetry)

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Visit link(s) for more details

1. [Disable VS Code telemetry](https://code.visualstudio.com/docs/configure/telemetry)

    > Set `telemetry.telemetryLevel` to `off` in VS Code settings. Restart VS Code to stop crash reporting.

### [Julia (VSCode)](https://www.julia-vscode.org/)

> You can help improve the Julia VS Code extension by sending usage statistics and exceptions to the development team. By default, telemetry and crash report data are not collected, but rather the user has to opt-in to have their data sent.

- [Telemetry details](https://www.julia-vscode.org/docs/stable/userguide/privacy/#Collecting-Data-1)
- [Privacy policy](https://www.julia-vscode.org/docs/stable/userguide/privacy/#Using-Collected-Data-1)

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Anonymous, non-identifying usage and error data is sent to the development team.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "julia.enableTelemetry": false
}
```

#### Crash data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ❌          | ❌            | ✔            |

> Stack traces from errors in the extension are sent to the development team. Those stack traces can contain identifying information, for example filenames.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "julia.enableCrashReporter": false
}
```

### [PrintCode (VSCode)](https://marketplace.visualstudio.com/items?itemName=nobuhito.printcode)

> PrintCode can include Google Analytics in the HTML it generates for printed pages.

- [Telemetry details](https://github.com/nobuhito/vscode.printcode/blob/master/README.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Generated page Google Analytics

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

> Disables inclusion of Google Analytics in generated print pages.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "printcode.disableTelemetry": true
}
```

### [REST Client (VSCode)](https://marketplace.visualstudio.com/items?itemName=humao.rest-client)

> REST Client can send anonymous usage data when enabled. Telemetry is disabled by default.

- [Telemetry details](https://github.com/Huachao/vscode-restclient/blob/master/README.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "rest-client.enableTelemetry": false
}
```

### [Serverless IDE (VSCode)](https://marketplace.visualstudio.com/items?itemName=ThreadHeap.serverless-ide-vscode)

> ServerlessIDE collects anonymous information related to the usage of the extensions, such as which commands were run, as well as performance and error data.

- [Telemetry details](https://github.com/threadheap/serverless-ide-vscode/blob/master/packages/vscode/README.md)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data and crash reports

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ✔            |

> Restart VS Code after changing the extension telemetry setting. Do not rely on legacy VS Code global telemetry.enableTelemetry in modern versions.

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "serverlessIDE.telemetry.enableTelemetry": false
}
```

### [Terminal (VSCode)](https://marketplace.visualstudio.com/items?itemName=formulahendry.terminal)

> Terminal uses Application Insights to track telemetry data. By default, telemetry data collection is turned on.

- [Telemetry details](https://github.com/formulahendry/vscode-terminal/tree/master#telemetry-data)
- Privacy policy: ❌

List of known telemetry channels:

#### Usage data

| Official | Usage data | Update check | Error report |
| :------: | :--------: | :----------: | :----------: |
| ✔        | ✔          | ❌            | ❌            |

Use methods described below to opt-out of this telemetry channel.

##### 1. Edit config file (JSON)

###### Scope: 👤 User

| OS      | Path                                                        |
| ------- | ----------------------------------------------------------- |
| Linux   | `$HOME/.config/Code/User/settings.json`                     |
| macOS   | `$HOME/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json`                         |

###### Content

```json
{
  "terminal.enableAppInsights": false
}
```
