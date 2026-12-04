# azure-mastery

Hands-on Azure infrastructure built from scratch: governance, networking, security, app hosting, containers, event-driven services and DR, all defined as code (Bicep, later Terraform) and deployed through pipelines.

Each lab starts from a realistic problem statement ("a contractor must restart VMs but never delete them"), gets built, then gets **broken on purpose and debugged**. What broke and how I found it is logged in [`incidents.md`](./incidents.md).

## Repository layout

| Folder | What lives here |
|---|---|
| [`subscription/`](./subscription) | Subscription-scope deployments: policy definitions and initiatives, policy assignments, budgets, custom RBAC roles |
| [`modules/`](./modules) | Reusable Bicep modules (storage, VNet, Key Vault, ...) consumed by the labs |
| [`labs/`](./labs) | One folder per lab (`dayNN-topic/`) with its templates and a `notes.md`: problem, approach, what broke, takeaways |
| [`incidents.md`](./incidents.md) | Break/fix log: symptom → investigation → root cause → fix |

## Progress

| Area | Topics | Status |
|---|---|---|
| Governance | Bicep basics, custom RBAC roles, Azure Policy initiatives, tag remediation, locks, Resource Graph | 🟡 In progress |
| Networking | Hub-and-spoke, peering, NSG/ASG, Bastion, Azure Firewall + UDR, private DNS | ⬜ Planned |
| Security & monitoring | Key Vault + managed identity, private endpoints, Log Analytics, KQL, alerts | ⬜ Planned |
| App on Azure | Static Web Apps, App Service, Entra ID auth (MSAL), passwordless Azure SQL, App Insights, CI/CD with OIDC | ⬜ Planned |
| Containers | ACR, AKS (workload identity, ingress, autoscaling), Container Apps | ⬜ Planned |
| Event-driven | Functions, Service Bus, Event Grid, Durable Functions, API Management | ⬜ Planned |
| HA / DR | Backup, Site Recovery, SQL failover groups, multi-region Front Door | ⬜ Planned |

## Deploying

Prerequisites: Azure CLI and Bicep (`az bicep install`), logged in with `az login`.

```bash
# Preview a subscription-scope deployment
az deployment sub what-if \
  --location centralindia \
  --template-file subscription/<file>.bicep

# Deploy it
az deployment sub create \
  --location centralindia \
  --template-file subscription/<file>.bicep

# Resource-group-scope labs
az deployment group create \
  --resource-group <rg-name> \
  --template-file labs/<dayNN-topic>/main.bicep
```

Labs are designed to be torn down after each session:

```bash
az group delete --name <rg-name> --yes --no-wait
```

## Conventions

- **Naming:** `<type>-<workload>-<env>-<region>`, e.g. `rg-azmastery-dev-cin`
- **Required tags:** `owner`, `env`, `costCenter` (enforced by policy in `subscription/`)
- **No secrets in the repo:** subscription and tenant IDs are parameters; secrets live in Key Vault
- **Least privilege:** custom roles over broad built-ins where the built-ins grant more than needed

## Notes

This is a personal learning lab, not production infrastructure. Costs are kept low by tearing resources down after each session and using a budget alert.