---
id: cc-azure-core
title: VMs, Blob storage and Entra RBAC
level: 2
minutes: 16
module: Part 5: Microsoft Azure
---
Azure’s **Virtual Machines** and **Blob Storage** cover the same IaaS object-and-compute ground as EC2/S3 and GCE/GCS—cloud-models **building + warehouse** again. What differs is **Entra ID** woven into **Role-Based Access Control (RBAC)**: assignments like `Storage Blob Data Contributor` on a scope, not only legacy account keys. Placement interviews at Microsoft-centric partners expect you to say **no shared keys in app config**.

## Azure VMs

Choose **size series** (B for burstable dev, D for general), **disk** (Premium SSD vs Standard), **availability set/zone** for SLA stories. **Extensions** install agents (monitoring, antivirus). **Managed identities** let VM fetch secrets without passwords on disk.

| Component | Note |
|---|---|
| NIC | Lives in subnet of VNet |
| NSG | Filters NIC traffic |
| Public IP | Optional; prefer LB front door |

**Server-side encryption** (on by default), **encryption at host**, and the older **Azure Disk Encryption (ADE)** extension (retiring Sept 2028) appear in security units—name-check for vivas.

## Blob storage

**Storage account** holds containers; containers hold blobs (block, append, page). **Access tiers**: Hot, Cool, Cold, Archive. **Soft delete** and **versioning** recover fat-finger deletes during fest site updates.

**Microsoft Entra ID auth** to data plane beats `AccountKey` in `web.config`. **SAS tokens** time-scope delegated access—parallel to S3 pre-signed URLs.

Static website hosting on `$web` container plus **Azure CDN** or **Front Door**—same architecture pattern as other clouds.

## Entra RBAC on storage

Assign roles at subscription, RG, or individual storage account. **Least privilege**: intern gets read-only on `rg-lab` blobs, not Owner on subscription.

```bash
# nocheck
az storage account create --name skillgridlabstore --resource-group rg-skillgrid-lab \
  --location centralindia --sku Standard_LRS
az storage container create --account-name skillgridlabstore --name resumes --auth-mode login
az role assignment create --assignee user@college.ac.in --role "Storage Blob Data Contributor" \
  --scope /subscriptions/SUB_ID/resourceGroups/rg-skillgrid-lab/providers/Microsoft.Storage/storageAccounts/skillgridlabstore
```

## Under the hood

Storage **replication** (LRS, ZRS, GRS) trades cost vs durability geography. **Throttling** appears if concurrency spikes—partition hot paths in high-volume log ingestion.

Indian scenario: training and placement office stores **anonymised practice test PDFs** in Cool tier; active week before drive moves hot copies via lifecycle policy.

**Availability zones** on VM and **ZRS** storage replication pair for DR answers when examiner asks “survive datacentre loss in India region”—name the trade-off in rupees vs uptime.

> warn: **Storage account keys rotate** but one leaked key bypasses RBAC until revoked—disable key usage where possible.

> tip: Link cloud-models **shared responsibility**: Microsoft patches hypervisor; you patch VM OS and **blob public access** settings (`allowBlobPublicAccess=false` default mindset).

## Interview angle

Contrast **management plane RBAC** (portal deploy) vs **data plane roles** (read blobs). Mention **managed identity** for VM → storage without secrets.

?? Managed identity on VM helps? | Faster CPU | Passwordless Azure resource auth* | Free bandwidth | Eliminates embedded credentials for Azure APIs.
?? Cool tier suits? | Minute-by-minute edits | Infrequent access with lower storage cost* | Primary SQL data | Cheaper for monthly retrieval patterns.
?? NSG applies to? | Entra users | Network interface traffic rules* | Blob objects | Virtual network traffic filtering.

Q: Why separate storage account per environment?
A: **Isolation and billing clarity**—dev script cannot wipe prod containers; finance tags per account.
T: Azure