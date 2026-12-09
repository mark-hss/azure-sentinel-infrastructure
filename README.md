# azure-sentinel-infrastructure

Proof-of-concept Infrastructure as Code project for deploying Microsoft Sentinel using Bicep.

## Current scope

The POC creates:

1. A dedicated Azure Resource Group.
2. A Log Analytics workspace in Australia East.
3. Microsoft Sentinel onboarding for that workspace.

No Azure deployment is performed by the validation scripts.

## Project structure

```text
.azure/
  infrastructure-plan.json
  insights.json
infra/
  main.bicep
  modules/
    resource-group.bicep
    log-analytics.bicep
    sentinel.bicep
  parameters/
    dev.bicepparam
    test.bicepparam
    prod.bicepparam
scripts/
  validate.ps1
bicepconfig.json
```

## Security choices

- Workspace local authentication is disabled.
- Workspace access is restricted to Azure RBAC/resource permissions.
- The workspace is isolated in a dedicated resource group.
- Resource names and ingestion/query public network settings are configurable.
- Production retention is configurable separately from development and test.
- No secrets or credentials are stored in templates or parameter files.

## Validate locally

From PowerShell:

```powershell
./scripts/validate.ps1
```

The script builds the entry template and each environment parameter file. It does not run `az deployment` or create Azure resources.

## Deferred phase

The existing Phase 2 roadmap remains separate: syslog-ng, Azure Monitor Agent, data collection rules, RHEL VMs, networking, and load balancers are not included in this POC.
