---
id: cc-azure-intro
title: Azure subscriptions and CLI
level: 2
minutes: 15
module: Part 5: Microsoft Azure
---
**Microsoft Azure** speaks enterprise fluency: **subscriptions** (billing and policy boundary), **resource groups** (lifecycle container), and tight **Microsoft Entra ID** identity. Colleges on Office 365 already have directory DNA—Azure for Students credits feel like extending the same campus login story. Cloud-models **SaaS vs IaaS** lines blur when teams deploy VMs beside **Microsoft 365**—your job is to name which layer each product lives in.

## Subscriptions and resource groups

| Object | Purpose |
|---|---|
| Subscription | Billing + RBAC scope |
| Resource group | Holds related resources (RG per app/env) |
| Management group | Hierarchy above subscriptions (rare in labs) |

Delete a resource group → **all contained resources go**—fast cleanup after lab, catastrophic if prod mis-tagged.

## Regions

**Central India** (Pune) and **South India** (Chennai) anchor latency stories. Pair with **paired regions** DR narratives in advanced exams.

## Azure CLI

Login via browser; set default subscription for scripts.

```bash
# nocheck
az login
az account list --output table
az account set --subscription "Azure for Students"
az group create --name rg-skillgrid-lab --location centralindia
az vm create --resource-group rg-skillgrid-lab --name lab-vm --image Ubuntu2204 --size Standard_B1s --admin-username azureuser --generate-ssh-keys
```

**Azure Cloud Shell** offers Bash/PowerShell with persistent storage drive—handy in webinars.

## Under the hood

**ARM (Azure Resource Manager)** templates every resource; **RBAC** binds roles at scope `/subscriptions/.../resourceGroups/...`. **Azure Policy** enforces tags and regions—finance loves `CostCenter` enforcement. Treat each `az` deploy as creating an ARM resource with a stable `resourceId` you will reference in policies and diagnostics.

**Entra ID** (formerly Azure AD) is identity plane; subscription is billing plane—do not conflate “Azure login” with “subscription owner.”

Indian placement cell hosting **SharePoint + custom .NET API** often lands in one subscription with separate RGs—hybrid Microsoft stack advantage in interviews.

**Azure Advisor** and **Cost Management** nudge you to resize underused VMs—parallel to AWS Cost Explorer habits. Naming convention `rg-{app}-{env}-{region}` survives beyond semester when interns return as full-time engineers and curse cryptic resource names from last year’s lab.

> warn: **Free credits expire**; default VMs left in `rg-lab` still charge storage if disks linger after VM delete—check orphaned disks.

> tip: Map AWS→Azure: **account≈subscription**, **EC2≈VM**, **S3≈Blob**, **IAM user≈Entra user + RBAC**.

## Interview angle

Mention **hybrid cloud** familiarity: on-prem Active Directory synced to Entra, lift-shift VM to Azure. Students without .NET background still win marks naming **Central India** and **resource group hygiene**.

PowerShell vs Bash both work in `az` examples—pick one in lab and stay consistent; examiners care about **subscription scope**, not shell religion.

?? Resource group primarily groups? | IAM users only | Resources for lifecycle and organisation* | DNS zones only | RG deletion removes contained resources.
?? `az account set` changes? | VM size | Active CLI subscription context* | Entra password | Default subscription for commands.
?? Entra ID provides? | Object storage | Identity and authentication* | GPU drivers | Directory for users/apps.

Q: Why separate resource groups per environment?
A: **Blast radius and RBAC**: dev interns get Contributor on `rg-dev` only; prod stays locked—standard enterprise pattern.
T: Azure