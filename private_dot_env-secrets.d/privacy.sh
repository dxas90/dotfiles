# ============================================================
# General privacy
# ============================================================
export DO_NOT_TRACK=1

{{ if eq .chezmoi.os "darwin" -}}
# ============================================================
# AI agents and coding assistants
# ============================================================
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
export CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY=1
export DISABLE_TELEMETRY=1
export DISABLE_ERROR_REPORTING=1
export DISABLE_FEEDBACK_COMMAND=1
export GEMINI_TELEMETRY_ENABLED=false
export GEMINI_TELEMETRY_LOG_PROMPTS=false
export OPENCODE_DISABLE_SHARE=true
export AIDER_ANALYTICS=false
export CRUSH_DISABLE_METRICS=1

# Your existing AI tools
export HEADROOM_TELEMETRY=off
export OPENSHELL_TELEMETRY_ENABLED=false
export RTK_TELEMETRY_DISABLED=1

# Docker Agent - generic variable, preferably scoped
export TELEMETRY_ENABLED=false

# ============================================================
# AI / ML / LLM frameworks
# ============================================================
export HF_HUB_DISABLE_TELEMETRY=1
export DISABLE_TELEMETRY=1
export VLLM_NO_USAGE_STATS=1
export GRADIO_ANALYTICS_ENABLED=False
export ANONYMIZED_TELEMETRY=False
export SCARF_NO_ANALYTICS=true
export WANDB_MODE=disabled
export COMET_MODE=DISABLED
export CREWAI_DISABLE_TELEMETRY=true
export BROWSER_USE_TELEMETRY=false
export LANGCHAIN_TRACING_V2=false
export LANGSMITH_TRACING=false
export LITELLM_TELEMETRY=False
export RAY_USAGE_STATS_ENABLED=0
export ULTRALYTICS_SETTINGS_RESET=0

# ============================================================
# OpenTelemetry
# WARNING: also disables intentional application observability
# ============================================================
export OTEL_SDK_DISABLED=true
export OTEL_TRACES_EXPORTER=none
export OTEL_METRICS_EXPORTER=none
export OTEL_LOGS_EXPORTER=none

# ============================================================
# Cloud providers and cloud CLIs
# ============================================================
export SAM_CLI_TELEMETRY=0
export CDK_DISABLE_CLI_TELEMETRY=true
export AWS_BLOCKS_DISABLE_TELEMETRY=1
export AZURE_CORE_COLLECT_TELEMETRY=0
export AZURE_DEV_COLLECT_TELEMETRY=false
export CLOUDSDK_CORE_DISABLE_USAGE_REPORTING=true
export FUNCTIONS_CORE_TOOLS_TELEMETRY_OPTOUT=1
export SWA_DISABLE_TELEMETRY=true
export WRANGLER_SEND_METRICS=false
export VERCEL_TELEMETRY_DISABLED=1
export RAILWAY_NO_TELEMETRY=1
export SF_DISABLE_TELEMETRY=true
export SFDX_DISABLE_TELEMETRY=true
export SUPABASE_TELEMETRY_DISABLED=1

# ============================================================
# Infrastructure as Code / DevOps
# ============================================================
export CHECKPOINT_DISABLE=1
export TFCTL_TELEMETRY=disabled
export ARM_DISABLE_TERRAFORM_PARTNER_ID=true
export TEEM_DISABLE=true
export EARTHLY_DISABLE_ANALYTICS=1
export BATECT_ENABLE_TELEMETRY=false
export WERF_TELEMETRY=0
export PANTS_ANONYMOUS_TELEMETRY_ENABLED=false

# ============================================================
# Git and development tools
# ============================================================
export GH_TELEMETRY=false
export HOMEBREW_NO_ANALYTICS=1
export YARN_ENABLE_TELEMETRY=0
export CHOOSENIM_NO_ANALYTICS=1

# ============================================================
# JavaScript / TypeScript frameworks
# ============================================================
export NEXT_TELEMETRY_DISABLED=1
export NUXT_TELEMETRY_DISABLED=1
export ASTRO_TELEMETRY_DISABLED=1
export GATSBY_TELEMETRY_DISABLED=1
export TURBO_TELEMETRY_DISABLED=1
export STORYBOOK_DISABLE_TELEMETRY=1
export STRAPI_TELEMETRY_DISABLED=true
export NG_CLI_ANALYTICS=false
export MUI_X_TELEMETRY_DISABLED=true
export CUBEJS_TELEMETRY=false
export HINT_TELEMETRY=off
export SKU_TELEMETRY=false
export VUEDX_TELEMETRY=off
export PRISMA_TELEMETRY_INFORMATION=none

# ============================================================
# .NET / PowerShell / Microsoft tools
# ============================================================
export DOTNET_CLI_TELEMETRY_OPTOUT=1
export DOTNET_HTTPREPL_TELEMETRY_OPTOUT=1
export DOTNET_INTERACTIVE_CLI_TELEMETRY_OPTOUT=1
export DOTNET_UPGRADEASSISTANT_TELEMETRY_OPTOUT=1
export DOTNET_SCAFFOLD_TELEMETRY_OPTOUT=1
export DOTNET_SVCUTIL_TELEMETRY_OPTOUT=1
export MLDOTNET_CLI_TELEMETRY_OPTOUT=1
export POWERSHELL_TELEMETRY_OPTOUT=1
export ASPIRE_CLI_TELEMETRY_OPTOUT=true
export TESTINGPLATFORM_TELEMETRY_OPTOUT=1
export NUKE_TELEMETRY_OPTOUT=1
export MSSQL_CLI_TELEMETRY_OPTOUT=1
export PP_TOOLS_TELEMETRY_OPTOUT=1

# ============================================================
# Databases and data platforms
# ============================================================
export HASURA_GRAPHQL_ENABLE_TELEMETRY=false
export INFLUXD_REPORTING_DISABLED=true
export MEILI_NO_ANALYTICS=true
export MELTANO_DISABLE_TRACKING=true
export NOCODB_TELEMETRY_DISABLED=true
export QDRANT__TELEMETRY_DISABLED=true

# ============================================================
# Python applications
# ============================================================
export STREAMLIT_BROWSER_GATHER_USAGE_STATS=false
export DAGSTER_DISABLE_TELEMETRY=1
export DBT_SEND_ANONYMOUS_USAGE_STATS=false

# ============================================================
# Mobile development
# ============================================================
export EXPO_NO_TELEMETRY=1
export FASTLANE_OPT_OUT_USAGE=YES
export COCOAPODS_DISABLE_STATS=true

export HERMES_OTEL_CONTENT_CAPTURE=off
{{ end -}}

# vim: set syn=sh ts=4 sw=4 et filetype=sh
