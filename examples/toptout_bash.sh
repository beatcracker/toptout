#!/usr/bin/env bash

# https://toptout.me

cleanup () {
  # We're sourced, so cleanup is needed
  unset $(compgen -v | grep '^toptout_')
}

trap cleanup RETURN EXIT

toptout_name="$(basename "${BASH_SOURCE[0]}")"

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]
then
  toptout_sourced='False'
else
  toptout_sourced='True'
fi

toptout_usage="
Usage:

  . './${toptout_name}' -exvdh

Arguments:

  -e : set environment variables.
       You must source script for this to work: . './${toptout_name}' -e
  -x : execute commands
  -v : verbose
  -d : dry run
  -h : this help"

toptout_warn=$'
WARNING:
  -e specified, but script is not sourced!
  Environment variables wouldn\'t be exported to your shell session.'

toptout_env='False'
toptout_exec='False'
toptout_dry='False'
toptout_verbose='False'

OPTIND=1

while getopts ":exdvh" opt
do
  case $opt in
  e)
    toptout_env='True'
    [[ "${toptout_sourced}" != 'True' ]] && >&2 echo -e "\033[31m${toptout_warn}\033[0m"
  ;;
  x)
    toptout_exec='True'
  ;;
  d)
    toptout_dry='True'
  ;;
  v)
    toptout_verbose='True'
  ;;
  h|\?)
    toptout_help='True'
    echo "${toptout_usage}"
  ;;
  esac
done

if [[ -n "${toptout_help}" ]]
then
  [[ "${toptout_sourced}" == 'True' ]] && return || exit
fi

if [[ "${toptout_env}" == 'False' && "${toptout_exec}" == 'False' ]]
then
  echo "${toptout_usage}"
  [[ "${toptout_sourced}" == 'True' ]] && return || exit
fi

in_path () {
  for item in "$@"
  do
    [[ "${toptout_verbose}" == 'True' ]] && echo -en "  Cheking if \033[32m${item}\033[0m is in PATH: "
    if command -v "${item}" > /dev/null 2>&1
    then
      [[ "${toptout_verbose}" == 'True' ]] && echo -e "\033[32mTrue\033[0m"
      return 0
    else
      [[ "${toptout_verbose}" == 'True' ]] && echo -e "\033[33mFalse\033[0m"
    fi
  done
  return 1
}

run_cmd () {
  [[ "${toptout_verbose}" == 'True' ]] && echo -e "\033[32mExecuting command           :\033[0m \033[33m${1} ${2}\033[0m"
  [[ "${toptout_dry}" == 'False' ]] && "${1}" ${2}
}

set_env () {
  if [[ ${2} ]]
  then
    [[ "${toptout_verbose}" == 'True' ]] && echo -e "\033[32mSetting environment variable  :\033[0m \033[33m${1}=${2}\033[0m"
    [[ "${toptout_dry}" == 'False' ]] && export "${1}"="${2}"
  else
    [[ "${toptout_verbose}" == 'True' ]] && echo -e "\033[32mRemoving environment variable :\033[0m \033[33m${1}\033[0m"
    [[ "${toptout_dry}" == 'False' ]] && unset "${1}"
  fi
}

[[ "${toptout_verbose}" == 'True' ]] && echo -e "\033[95m
    ______            __              __
   /_  __/___  ____  / /_____  __  __/ /_
    / / / __ \/ __ \/ __/ __ \/ / / / __/
   / / / /_/ / /_/ / /_/ /_/ / /_/ / /_
  /_/  \____/ .___/\__/\____/\__,_/\__/
            /_/
\033[0m
Easily opt-out from telemetry collection
________________________________________

           https://toptout.me
________________________________________

Current settings:

  Set environment variables: ${toptout_env}
  Execute commands         : ${toptout_exec}
  Verbose                  : ${toptout_verbose}
  Dry run                  : ${toptout_dry}
________________________________________
"

# Canvas LMS
# https://github.com/instructure/canvas-lms

# Usage data
# https://github.com/instructure/canvas-lms/blob/master/lib/tasks/db_load_data.rake
[[ "${toptout_env}" == 'True' ]] && set_env 'CANVAS_LMS_STATS_COLLECTION' 'opt_out'

# Eternal Terminal
# https://github.com/MisterTea/EternalTerminal

# Crash data
[[ "${toptout_env}" == 'True' ]] && set_env 'ET_NO_TELEMETRY' '1'

# Firefox
# https://www.mozilla.org/firefox/

# Enable policies (macOS)
# https://github.com/mozilla/policy-templates/tree/master/mac
case "$OSTYPE" in
  darwin*)
    if [[ "${toptout_exec}" == 'True' ]]
    then
      if in_path 'firefox'
      then
        if in_path 'defaults'
        then
          run_cmd 'defaults' 'write /Library/Preferences/org.mozilla.firefox EnterprisePoliciesEnabled -bool TRUE'
        fi
      fi
    fi
  ;;
esac

# Firefox
# https://www.mozilla.org/firefox/

# Usage data
# https://github.com/mozilla/policy-templates/blob/master/README.md
case "$OSTYPE" in
  darwin*)
    if [[ "${toptout_exec}" == 'True' ]]
    then
      if in_path 'firefox'
      then
        if in_path 'defaults'
        then
          run_cmd 'defaults' 'write /Library/Preferences/org.mozilla.firefox DisableTelemetry -bool TRUE'
        fi
      fi
    fi
  ;;
esac

# Homebrew
# https://brew.sh

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'HOMEBREW_NO_ANALYTICS' '1'

# Homebrew
# https://brew.sh

# Usage data (alternate environment variable)
# https://github.com/Homebrew/brew/blob/6ad92949e910041416d84a53966ec46b873e069f/Library/Homebrew/utils/analytics.sh#L38
[[ "${toptout_env}" == 'True' ]] && set_env 'HOMEBREW_NO_ANALYTICS_THIS_RUN' '1'

# Homebrew
# https://brew.sh

# Update check
# https://docs.brew.sh/Manpage
[[ "${toptout_env}" == 'True' ]] && set_env 'HOMEBREW_NO_AUTO_UPDATE' '1'

# LYNX VFX
# https://github.com/LucaScheller/VFX-LYNX

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'LYNX_ANALYTICS' '0'

# Microsoft 365 Apps for enterprise
# https://www.microsoft.com/en-us/microsoft-365/enterprise

# Diagnostic data
# https://learn.microsoft.com/en-us/microsoft-365-apps/privacy/manage-privacy-controls
case "$OSTYPE" in
  darwin*)
    if [[ "${toptout_exec}" == 'True' ]]
    then
      if in_path 'winword'
      then
        if in_path 'defaults'
        then
          run_cmd 'defaults' 'write com.microsoft.office DiagnosticDataTypePreference -string ZeroDiagnosticData'
        fi
      fi
    fi
  ;;
esac

# Quickwit 0.6
# https://quickwit.io/

# Usage data
# https://quickwit.io/docs/0.6.5/reference/cli#qw_disable_telemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'QW_DISABLE_TELEMETRY' '1'

# Automagica
# https://automagica.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'AUTOMAGICA_NO_TELEMETRY' 'ANY_VALUE'

# AWS SAM CLI
# https://aws.amazon.com/serverless/sam/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'SAM_CLI_TELEMETRY' '0'

# Azure CLI
# https://learn.microsoft.com/en-us/cli/azure/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'AZURE_CORE_COLLECT_TELEMETRY' '0'

# Google Cloud SDK
# https://cloud.google.com/sdk

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'CLOUDSDK_CORE_DISABLE_USAGE_REPORTING' 'true'

# Hookdeck CLI v2
# https://hookdeck.com/

# Usage data
# https://github.com/hookdeck/hookdeck-cli/blob/c117a4d8e4e1694138f534b1aaca678e303d5413/pkg/hookdeck/client.go#L311-L324
[[ "${toptout_env}" == 'True' ]] && set_env 'HOOKDECK_CLI_TELEMETRY_DISABLED' '1'

# Hookdeck CLI (before v2)
# https://hookdeck.com/

# Usage data (historical)
# https://github.com/hookdeck/hookdeck-cli/blob/8c2e18bfd5d413e1d2418c5a73d56791b3bfb513/pkg/hookdeck/client.go
[[ "${toptout_env}" == 'True' ]] && set_env 'HOOKDECK_CLI_TELEMETRY_OPTOUT' 'ANY_VALUE'

# Netdata
# https://www.netdata.cloud

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'DO_NOT_TRACK' '1'

# Netlify CLI
# https://netlify.com

# Usage and error telemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'NETLIFY_TELEMETRY_DISABLED' '1'

# Scaleway CLI (v2)
# https://www.scaleway.com/en/cli/

# Usage data
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'scw'
  then
    run_cmd 'scw' 'config set send-telemetry=false'
  fi
fi

# Stripe CLI
# https://stripe.com/docs/stripe-cli

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'STRIPE_CLI_TELEMETRY_OPTOUT' '1'

# Tilt
# https://tilt.dev

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'DO_NOT_TRACK' '1'

# Mattermost Server
# https://mattermost.com/

# Diagnostic data
# https://docs.mattermost.com/administration-guide/manage/telemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'MM_LOGSETTINGS_ENABLEDIAGNOSTICS' 'false'

# Mattermost Server
# https://mattermost.com/

# Security Update Check
# https://docs.mattermost.com/administration-guide/manage/telemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'MM_SERVICESETTINGS_ENABLESECURITYFIXALERT' 'false'

# Aerospike
# https://aerospike.com/

# Standalone Telemetry Agent usage data
# https://github.com/aerospike/aerospike-telemetry-agent/blob/master/doc/README.md
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path '/opt/aerospike/telemetry/telemetry.py'
  then
    run_cmd '/opt/aerospike/telemetry/telemetry.py' '/etc/aerospike/telemetry.conf --disable'
  fi
fi

# Feast
# https://feast.dev/

# Usage and error reports
[[ "${toptout_env}" == 'True' ]] && set_env 'FEAST_USAGE' 'False'

# Feast 0.10
# https://feast.dev/

# Usage and error reports
[[ "${toptout_env}" == 'True' ]] && set_env 'FEAST_TELEMETRY' 'False'

# InfluxDB 2
# https://www.influxdata.com/

# Usage data (InfluxDB 2)
# https://docs.influxdata.com/influxdb/v2/reference/config-options/
[[ "${toptout_env}" == 'True' ]] && set_env 'INFLUXD_REPORTING_DISABLED' 'true'

# InfluxDB 3 Core and Enterprise
# https://www.influxdata.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'INFLUXDB3_DISABLE_TELEMETRY_UPLOAD' 'true'

# Meltano
# https://www.meltano.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'MELTANO_SEND_ANONYMOUS_USAGE_STATS' 'false'

# Meltano
# https://www.meltano.com/

# Usage data (alternative environment variable)
# https://docs.meltano.com/reference/settings#disable_tracking
[[ "${toptout_env}" == 'True' ]] && set_env 'MELTANO_DISABLE_TRACKING' 'true'

# Quilt
# https://quiltdata.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'QUILT_DISABLE_USAGE_METRICS' 'True'

# TimescaleDB
# https://www.timescale.com/

# Usage data and automatic version checks
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'psql'
  then
    run_cmd 'psql' '-c ALTER SYSTEM SET timescaledb.telemetry_level=off'
  fi
fi

# aliBuild
# https://github.com/alisw/alibuild

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'ALIBUILD_NO_ANALYTICS' '1'

# Angular
# https://angular.dev/

# Usage data
# https://angular.dev/cli/analytics/disable
[[ "${toptout_env}" == 'True' ]] && set_env 'NG_CLI_ANALYTICS' 'false'

# Angular
# https://angular.dev/

# Workspace analytics
# https://angular.dev/cli/analytics/disable
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'ng'
  then
    run_cmd 'ng' 'analytics off'
  fi
fi

# Angular
# https://angular.dev/

# Custom analytics (before Angular CLI v15)
# https://github.com/angular/angular-cli/blob/14.2.x/docs/design/analytics.md
[[ "${toptout_env}" == 'True' ]] && set_env 'NG_CLI_ANALYTICS_SHARE' 'false'

# Appc Daemon
# https://github.com/appcelerator/appc-daemon

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'APPCD_TELEMETRY' '0'

# App Center CLI
# https://github.com/microsoft/appcenter-cli/

# Usage data (command)
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'appcenter'
  then
    run_cmd 'appcenter' 'telemetry off'
  fi
fi

# App Center CLI
# https://github.com/microsoft/appcenter-cli/

# Usage data (env. var)
# https://github.com/microsoft/appcenter-cli/blob/master/src/util/profile/telemetry.ts
[[ "${toptout_env}" == 'True' ]] && set_env 'MOBILE_CENTER_TELEMETRY' 'off'

# Arduino CLI
# https://docs.arduino.cc/arduino-cli/

# Update check
# https://docs.arduino.cc/arduino-cli/installation
[[ "${toptout_env}" == 'True' ]] && set_env 'ARDUINO_UPDATER_ENABLE_NOTIFICATION' 'false'

# AWS Amplify CLI (Gen 1)
# https://aws.amazon.com/amplify/

# Usage data
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'amplify'
  then
    run_cmd 'amplify' 'configure --usage-data-off'
  fi
fi

# Bot Framework CLI
# https://github.com/microsoft/botframework-cli

# Usage data
# https://github.com/microsoft/botframework-cli/tree/main/packages/cli#bf-configsettelemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'BF_CLI_TELEMETRY' 'false'

# Capacitor
# https://capacitorjs.com

# Usage data
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'cap'
  then
    if in_path 'npx'
    then
      run_cmd 'npx' 'cap telemetry off'
    fi
  fi
fi

# Carbon Design System
# https://www.carbondesignsystem.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'CARBON_TELEMETRY_DISABLED' '1'

# choosenim
# https://github.com/dom96/choosenim

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'CHOOSENIM_NO_ANALYTICS' '1'

# CocoaPods
# https://cocoapods.org/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'COCOAPODS_DISABLE_STATS' 'true'

# Apache Cordova CLI
# https://cordova.apache.org

# Usage data
# https://cordova.apache.org/archive/docs/en/12.x-2025.01/reference/cordova-cli/#cordova-telemetry-command
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'cordova'
  then
    run_cmd 'cordova' 'telemetry off'
  fi
fi

# Cube.js
# https://cube.dev/

# Usage data
# https://cube.dev/docs/reference/environment-variables#general
[[ "${toptout_env}" == 'True' ]] && set_env 'CUBEJS_TELEMETRY' 'false'

# Dagster
# https://dagster.io/

# Usage data (environment variable)
# https://github.com/dagster-io/dagster/blob/master/python_modules/dagit/dagit/telemetry.py
[[ "${toptout_env}" == 'True' ]] && set_env 'DAGSTER_DISABLE_TELEMETRY' 'ANY_VALUE'

# .NET Interactive
# https://github.com/dotnet/interactive

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'DOTNET_INTERACTIVE_CLI_TELEMETRY_OPTOUT' '1'

# dotnet-svcutil
# https://docs.microsoft.com/en-us/dotnet/core/additional-tools/dotnet-svcutil-guide

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'DOTNET_SVCUTIL_TELEMETRY_OPTOUT' '1'

# DVC
# https://dvc.org/

# Usage Analytics
[[ "${toptout_env}" == 'True' ]] && set_env 'DVC_NO_ANALYTICS' 'true'

# Fastlane
# https://fastlane.tools/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'FASTLANE_OPT_OUT_USAGE' 'YES'

# Flagsmith API (historical self-hosted)
# https://flagsmith.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'ENABLE_TELEMETRY' 'False'

# Flutter
# https://flutter.dev/

# Analytics and crash reporting
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'flutter'
  then
    run_cmd 'flutter' '--disable-analytics'
  fi
fi

# Flutter
# https://flutter.dev/

# Analytics and crash reporting (historical CLI config)
# https://flutter.googlesource.com/mirrors/flutter/+/refs/tags/3.22.0-27.0.pre/packages/flutter_tools/lib/runner.dart
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'flutter'
  then
    run_cmd 'flutter' 'config --no-analytics'
  fi
fi

# Gatsby
# https://www.gatsbyjs.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'GATSBY_TELEMETRY_DISABLED' '1'

# Go
# https://go.dev/

# Usage data
# https://go.dev/doc/telemetry
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'go'
  then
    run_cmd 'go' 'telemetry off'
  fi
fi

# Hasura GraphQL engine
# https://hasura.io

# GraphQL Engine server usage data
# https://hasura.io/docs/2.0/deployment/graphql-engine-flags/reference/
[[ "${toptout_env}" == 'True' ]] && set_env 'HASURA_GRAPHQL_ENABLE_TELEMETRY' 'false'

# Humbug
# https://github.com/bugout-dev/humbug

# Usage data
# https://github.com/bugout-dev/humbug/issues/13
[[ "${toptout_env}" == 'True' ]] && set_env 'BUGGER_OFF' '1'

# ImageGear
# https://www.accusoft.com/products/imagegear-collection/imagegear/

# Usage data
# https://help.accusoft.com/ImageGear/v18.8/Linux/Installation.html
case "$OSTYPE" in
  linux*)
    [[ "${toptout_env}" == 'True' ]] && set_env 'IG_PRO_OPT_OUT' 'YES'
  ;;
esac

# Ionic CLI
# https://ionicframework.com/

# Usage data
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'ionic'
  then
    run_cmd 'ionic' 'config set --global telemetry false'
  fi
fi

# MeiliSearch
# https://github.com/meilisearch/MeiliSearch

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'MEILI_NO_ANALYTICS' 'true'

# ML.NET CLI
# https://docs.microsoft.com/en-us/dotnet/machine-learning/automate-training-with-cli

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'MLDOTNET_CLI_TELEMETRY_OPTOUT' 'True'

# mssql-cli
# https://github.com/dbcli/mssql-cli

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'MSSQL_CLI_TELEMETRY_OPTOUT' 'True'

# .NET Core SDK
# https://docs.microsoft.com/en-us/dotnet/core/tools/index

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'DOTNET_CLI_TELEMETRY_OPTOUT' 'true'

# Next.js
# https://nextjs.org

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'NEXT_TELEMETRY_DISABLED' '1'

# NocoDB
# https://www.nocodb.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'NC_DISABLE_TELE' '1'

# NocoDB
# https://www.nocodb.com/

# Sentry error reports
[[ "${toptout_env}" == 'True' ]] && set_env 'NC_DISABLE_ERR_REPORTS' 'true'

# Nuxt
# https://nuxt.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'NUXT_TELEMETRY_DISABLED' '1'

# Nuxt
# https://nuxt.com/

# Usage data (Nuxt 2 CLI)
# https://nuxt.com/docs/2.x/api/configuration/configuration-telemetry
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'nuxt' 'nuxi'
  then
    if in_path 'npx'
    then
      run_cmd 'npx' 'nuxt telemetry disable --global'
    fi
  fi
fi

# One Codex API - Python Client Library and CLI
# https://www.onecodex.com/

# Error reports
[[ "${toptout_env}" == 'True' ]] && set_env 'ONE_CODEX_NO_TELEMETRY' 'True'

# Ory
# https://www.ory.sh/

# Usage data (startup identification remains)
[[ "${toptout_env}" == 'True' ]] && set_env 'SQA_OPT_OUT' 'true'

# Oryx
# https://github.com/microsoft/Oryx

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'ORYX_DISABLE_TELEMETRY' 'true'

# Lightstep OpenTelemetry Node Launcher (deprecated)
# https://github.com/lightstep/otel-launcher-node/

# Host metrics export
# https://github.com/lightstep/otel-launcher-node/blob/main/README.md
[[ "${toptout_env}" == 'True' ]] && set_env 'LS_METRICS_HOST_ENABLED' '0'

# Pants
# https://www.pantsbuild.org/

# Usage data
# https://www.pantsbuild.org/2.32/reference/subsystems/anonymous-telemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'PANTS_ANONYMOUS_TELEMETRY_ENABLED' 'false'

# Microsoft Power Platform CLI
# https://learn.microsoft.com/en-us/power-platform/developer/cli/introduction

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'PP_TOOLS_TELEMETRY_OPTOUT' '1'

# Prisma 8
# https://www.prisma.io/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'PRISMA_DISABLE_TELEMETRY' '1'

# Prisma 6–7
# https://www.prisma.io/

# Usage data (Prisma 6)
# https://www.prisma.io/docs/orm/v6/tools/prisma-cli
[[ "${toptout_env}" == 'True' ]] && set_env 'CHECKPOINT_DISABLE' '1'

# projector-cli
# https://github.com/projector-cli/projector-cli

# CLI error reports
[[ "${toptout_env}" == 'True' ]] && set_env 'TELEMETRY_ENABLED' '0'

# PROSE Code Accelerator SDK
# https://www.microsoft.com/en-us/research/group/prose/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'PROSE_TELEMETRY_OPTOUT' 'ANY_VALUE'

# Rasa Open Source 3.x
# https://rasa.com/

# Usage data
# https://legacy-docs-oss.rasa.com/docs/rasa/telemetry/telemetry/
[[ "${toptout_env}" == 'True' ]] && set_env 'RASA_TELEMETRY_ENABLED' 'false'

# Rasa Pro
# https://rasa.com/

# Usage data
# https://rasa.com/docs/reference/telemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'RASA_TELEMETRY_ENABLED' 'false'

# ReportPortal (JS client)
# https://github.com/reportportal/client-javascript

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'REPORTPORTAL_CLIENT_JS_NO_ANALYTICS' 'true'

# ReportPortal Pytest plugin
# https://github.com/reportportal/agent-python-pytest

# Google Analytics launch metadata
# https://github.com/reportportal/client-Python/blob/master/reportportal_client/client.py#L745-L746
[[ "${toptout_env}" == 'True' ]] && set_env 'AGENT_NO_ANALYTICS' '1'

# RESTler
# https://github.com/microsoft/restler-fuzzer

# Usage data
# https://github.com/microsoft/restler-fuzzer/blob/main/docs/user-guide/Telemetry.md
[[ "${toptout_env}" == 'True' ]] && set_env 'RESTLER_TELEMETRY_OPTOUT' '1'

# Rockset CLI
# https://rockset.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'ROCKSET_CLI_TELEMETRY_OPTOUT' '1'

# Testim Root Cause
# https://github.com/testimio/root-cause

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'SUGGESTIONS_OPT_OUT' 'ANY_VALUE'

# Rover CLI
# https://www.apollographql.com/docs/rover/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'APOLLO_TELEMETRY_DISABLED' '1'

# Salto CLI
# https://www.salto.io/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'SALTO_TELEMETRY_DISABLE' '1'

# Serverless Framework 3 and earlier
# https://www.serverless.com/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'SLS_TELEMETRY_DISABLED' '1'

# Serverless Framework 3 and earlier
# https://www.serverless.com/

# Usage data (alternate environment variable)
# https://github.com/serverless/serverless/blob/18d4d69eb3b1220814ab031690b6ef899280a93a/lib/utils/telemetry/are-disabled.js#L5-L9
[[ "${toptout_env}" == 'True' ]] && set_env 'SLS_TRACKING_DISABLED' '1'

# Salesforce CLI (sf)
# https://github.com/forcedotcom/cli

# Usage and error telemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'SF_DISABLE_TELEMETRY' 'true'

# Salesforce DX CLI (legacy sfdx)
# https://github.com/forcedotcom/cli

# Usage data (legacy sfdx CLI)
[[ "${toptout_env}" == 'True' ]] && set_env 'SFDX_DISABLE_TELEMETRY' 'true'

# SKU
# https://github.com/seek-oss/sku

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'SKU_TELEMETRY' 'false'

# Strapi
# https://strapi.io/

# Usage data
# https://docs.strapi.io/cms/usage-information
[[ "${toptout_env}" == 'True' ]] && set_env 'STRAPI_TELEMETRY_DISABLED' 'true'

# Strapi
# https://strapi.io/

# Update notifications (Strapi v4 and earlier)
# https://docs-v5.strapi.io/cms/migration/v4-to-v5/breaking-changes/removed-support-for-some-env-options
[[ "${toptout_env}" == 'True' ]] && set_env 'STRAPI_DISABLE_UPDATE_NOTIFICATION' 'true'

# Tuist
# https://tuist.io/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'TUIST_STATS_OPT_OUT' '1'

# TYPO3
# https://typo3.org/

# Core updater (classic installations)
# https://docs.typo3.org/m/typo3/reference-coreapi/13.4/en-us/Administration/Upgrade/Legacy/Index.html
[[ "${toptout_env}" == 'True' ]] && set_env 'TYPO3_DISABLE_CORE_UPDATER' '1'

# TYPO3
# https://typo3.org/

# Core updater (Apache compatibility)
# https://forge.typo3.org/issues/53188
[[ "${toptout_env}" == 'True' ]] && set_env 'REDIRECT_TYPO3_DISABLE_CORE_UPDATER' '1'

# vstest
# https://github.com/microsoft/vstest/

# Usage data
# https://github.com/microsoft/vstest/blob/main/src/vstest.console/TestPlatformHelpers/TestRequestManager.cs
[[ "${toptout_env}" == 'True' ]] && set_env 'VSTEST_TELEMETRY_OPTEDIN' '0'

# VueDX
# https://github.com/znck/vue-developer-experience

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'VUEDX_TELEMETRY' 'off'

# WAPM CLI (historical alpha)
# https://wasmer.io/

# Sentry error logging
# https://github.com/wasmerio/old-docs.wasmer.io/blob/master/ecosystem/wapm/cli.md
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'wapm'
  then
    run_cmd 'wapm' 'config set telemetry.enabled false'
  fi
fi

# webhint
# https://webhint.io/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'HINT_TELEMETRY' 'off'

# Webiny 5
# https://www.webiny.com/

# Usage data
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'webiny'
  then
    if in_path 'yarn'
    then
      run_cmd 'yarn' 'webiny disable-telemetry'
    fi
  fi
fi

# Webiny (before v5)
# https://www.webiny.com/

# Usage data (legacy frontend)
# https://raw.githubusercontent.com/webiny/webiny-js/0240c2000d1743160c601ae4ce40dd2f949d4d07/packages/telemetry/react.js
[[ "${toptout_env}" == 'True' ]] && set_env 'REACT_APP_WEBINY_TELEMETRY' 'false'

# Webiny (before v5)
# https://www.webiny.com/

# Usage data (legacy CLI)
# https://unpkg.com/@webiny/cli@3.2.0/cli.js
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'webiny'
  then
    if in_path 'yarn'
    then
      run_cmd 'yarn' 'webiny disable-tracking'
    fi
  fi
fi

# Yarn 2
# https://yarnpkg.com/

# Usage data
# https://yarnpkg.com/advanced/telemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'YARN_ENABLE_TELEMETRY' '0'

# AutomatedLab
# https://github.com/AutomatedLab/AutomatedLab

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'AUTOMATEDLAB_TELEMETRY_OPTIN' '0'

# AutomatedLab (legacy)
# https://github.com/AutomatedLab/AutomatedLab

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'AUTOMATEDLAB_TELEMETRY_OPTOUT' '1'

# AutoSPInstaller Online
# https://github.com/IvanJosipovic/AutoSPInstallerOnline

# Usage data
# https://github.com/IvanJosipovic/AutoSPInstallerOnline/blob/3b4d0e3a7220632a00e36194ce540b8b34e9ed18/AutoSPInstaller.Core/Startup.cs#L36
[[ "${toptout_env}" == 'True' ]] && set_env 'DisableTelemetry' 'True'

# Batect (before 0.85.0)
# https://www.batect.dev/

# Usage data (before v0.85.0)
[[ "${toptout_env}" == 'True' ]] && set_env 'BATECT_ENABLE_TELEMETRY' 'false'

# Chef Workstation
# https://docs.chef.io/workstation/

# Usage data
# https://docs.chef.io/workstation/25/privacy/#opting-out
[[ "${toptout_env}" == 'True' ]] && set_env 'CHEF_TELEMETRY_OPT_OUT' '1'

# Consul
# https://www.consul.io/

# Update check
# https://developer.hashicorp.com/consul/docs/reference/agent/configuration-file/general#disable_update_check
[[ "${toptout_env}" == 'True' ]] && set_env 'CHECKPOINT_DISABLE' 'ANY_VALUE'

# Dagger
# https://dagger.io/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'DO_NOT_TRACK' '1'

# decK
# https://github.com/Kong/deck

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'DECK_ANALYTICS' 'off'

# Earthly
# https://earthly.dev/

# Usage data
# https://github.com/earthly/earthly/blob/main/CHANGELOG.md#v0518---2021-07-08
[[ "${toptout_env}" == 'True' ]] && set_env 'EARTHLY_DISABLE_ANALYTICS' '1'

# F5 BIG-IP Terraform provider
# https://registry.terraform.io/providers/F5Networks/bigip/latest/docs

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'TEEM_DISABLE' 'true'

# F5 CLI
# https://clouddocs.f5.com/sdk/f5-cli/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'F5_ALLOW_TELEMETRY' 'false'

# Infracost
# https://www.infracost.io/

# Usage data
# https://www.infracost.io/docs/integrations/environment_variables/#infracost_self_hosted_telemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'INFRACOST_SELF_HOSTED_TELEMETRY' 'false'

# Infracost
# https://www.infracost.io/

# Update check
# https://www.infracost.io/docs/integrations/environment_variables/#infracost_skip_update_check
[[ "${toptout_env}" == 'True' ]] && set_env 'INFRACOST_SKIP_UPDATE_CHECK' 'true'

# KICS
# https://kics.io/

# Crash reporting
# https://github.com/Checkmarx/kics/issues/3876
[[ "${toptout_env}" == 'True' ]] && set_env 'DISABLE_CRASH_REPORT' '0'

# KICS
# https://kics.io/

# Usage data (legacy versions)
# https://github.com/Checkmarx/kics/issues/3876
[[ "${toptout_env}" == 'True' ]] && set_env 'KICS_COLLECT_TELEMETRY' '0'

# kPow
# https://kpow.io/

# Usage data
# https://docs.factorhouse.io/reference/data-collection
[[ "${toptout_env}" == 'True' ]] && set_env 'ALLOW_UI_ANALYTICS' 'false'

# kubeapt
# https://github.com/twosson/kubeapt

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'DASH_DISABLE_TELEMETRY' 'ANY_VALUE'

# MSLab
# https://github.com/microsoft/MSLab

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'MSLAB_TELEMETRY_LEVEL' 'None'

# Nuke
# https://nuke.build/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'NUKE_TELEMETRY_OPTOUT' '1'

# Packer
# https://www.packer.io/

# Update check
[[ "${toptout_env}" == 'True' ]] && set_env 'CHECKPOINT_DISABLE' '1'

# PnP PowerShell
# https://pnp.github.io/powershell/

# Update check
# https://pnp.github.io/powershell/articles/updatenotifications.html
[[ "${toptout_env}" == 'True' ]] && set_env 'PNPPOWERSHELL_UPDATECHECK' 'false'

# PnP PowerShell (before v3.4.2)
# https://pnp.github.io/powershell/

# Usage data
# https://pnp.github.io/powershell/articles/telemetry.html
[[ "${toptout_env}" == 'True' ]] && set_env 'PNPPOWERSHELL_DISABLETELEMETRY' 'true'

# Pulumi
# https://www.pulumi.com/

# Update check
[[ "${toptout_env}" == 'True' ]] && set_env 'PULUMI_SKIP_UPDATE_CHECK' 'true'

# Azure Service Fabric CLI
# https://docs.microsoft.com/en-us/azure/service-fabric/service-fabric-sfctl

# Usage data
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'sfctl'
  then
    run_cmd 'sfctl' 'settings telemetry set_telemetry --off'
  fi
fi

# Skaffold
# https://skaffold.dev/

# Usage data
if [[ "${toptout_exec}" == 'True' ]]
then
  if in_path 'skaffold'
  then
    run_cmd 'skaffold' 'config set --global collect-metrics false'
  fi
fi

# Telepresence
# https://www.telepresence.io/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'SCOUT_DISABLE' '1'

# Terraform
# https://www.terraform.io/

# Update check
# https://www.terraform.io/docs/commands/index.html#disable_checkpoint
[[ "${toptout_env}" == 'True' ]] && set_env 'CHECKPOINT_DISABLE' 'ANY_VALUE'

# Terraform Provider for Azure
# https://registry.terraform.io/providers/hashicorp/azurerm/latest

# Usage data
# https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs#disable_terraform_partner_id
[[ "${toptout_env}" == 'True' ]] && set_env 'ARM_DISABLE_TERRAFORM_PARTNER_ID' 'true'

# CDK for Terraform (archived)
# https://github.com/hashicorp/terraform-cdk

# Usage data
# https://docs.hashicorp.com/terraform/cdktf/telemetry
[[ "${toptout_env}" == 'True' ]] && set_env 'CHECKPOINT_DISABLE' 'ANY_VALUE'

# Vagrant
# https://www.vagrantup.com/

# Vagrant update check
# https://www.vagrantup.com/docs/other/environmental-variables#vagrant_checkpoint_disable
[[ "${toptout_env}" == 'True' ]] && set_env 'VAGRANT_CHECKPOINT_DISABLE' 'ANY_VALUE'

# Vagrant
# https://www.vagrantup.com/

# Vagrant box update check
# https://www.vagrantup.com/docs/other/environmental-variables#vagrant_box_update_check_disable
[[ "${toptout_env}" == 'True' ]] && set_env 'VAGRANT_BOX_UPDATE_CHECK_DISABLE' 'ANY_VALUE'

# Weave Net
# https://github.com/weaveworks/weave

# Update check (before v2.8.2)
# https://aventer-ug.github.io/weave/install/installing-weave
[[ "${toptout_env}" == 'True' ]] && set_env 'CHECKPOINT_DISABLE' '1'

# werf
# https://werf.io/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'WERF_TELEMETRY' '0'

# WKSctl
# https://github.com/weaveworks/wksctl

# Update check
[[ "${toptout_env}" == 'True' ]] && set_env 'CHECKPOINT_DISABLE' '1'

# AccessMap
# https://www.accessmap.io/

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'ANALYTICS' 'no'

# Oh My Zsh
# https://ohmyz.sh/

# Update checks (legacy environment override)
[[ "${toptout_env}" == 'True' ]] && set_env 'DISABLE_AUTO_UPDATE' 'true'

# PowerShell Core
# https://github.com/powershell/powershell

# Usage data
# https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_telemetry?view=powershell-7.6
[[ "${toptout_env}" == 'True' ]] && set_env 'POWERSHELL_TELEMETRY_OPTOUT' '1'

# PowerShell Core
# https://github.com/powershell/powershell

# Update check
# https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_update_notifications?view=powershell-7.6
[[ "${toptout_env}" == 'True' ]] && set_env 'POWERSHELL_UPDATECHECK' 'Off'

# Azure Application Insights (VSCode)
# https://marketplace.visualstudio.com/items?itemName=VisualStudioOnlineApplicationInsights.application-insights

# Usage data
[[ "${toptout_env}" == 'True' ]] && set_env 'AITOOLSVSCODE_DISABLETELEMETRY' 'ANY_VALUE'
