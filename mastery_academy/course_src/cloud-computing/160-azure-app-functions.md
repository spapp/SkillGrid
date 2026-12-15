---
id: cc-azure-paas
title: App Service and Azure Functions
level: 3
minutes: 15
module: Part 5: Microsoft Azure
---
Azure **PaaS** sweet spots are **App Service** (managed web apps) and **Azure Functions** (event-driven serverless). They sit above raw VMs the way cloud-models described **rent the kitchen**—you bring code; platform handles runtime patching, scale knobs, and HTTPS endpoints. A .NET-heavy campus might host **training portal APIs** on App Service while **webhook processors** for payment callbacks land on Functions.

## App Service

Deploy **Node, Python, Java, .NET** via Git, ZIP, or container. **App Service Plan** (compute pool) defines CPU/RAM and cost—shared plan for demos, Premium for production SLAs. **Deployment slots** (`staging` → `production`) enable zero-downtime swaps before placement portal release night.

**Built-in authentication** integrates Entra ID for faculty logins without writing OAuth from scratch—popular in internal tools.

| Feature | Benefit |
|---|---|
| Autoscale | CPU/queue driven |
| Managed certificates | Free TLS for custom domain |
| VNet integration | Reach private databases |

## Azure Functions

Triggers: HTTP, timer, queue, blob events. **Consumption plan** scales to zero; **Premium** reduces cold starts. **Durable Functions** orchestrate multi-step workflows—advanced viva extra.

Bindings abstract SDK boilerplate (output to Blob, input from Queue)—fast hackathon velocity.

## Pairing with data

**Azure SQL** or **Cosmos DB** behind private endpoint; Function/App Service uses **managed identity** to connect. **Application Insights** traces failures when 500 students hammer login simultaneously.

```bash
# nocheck
az functionapp create --resource-group rg-skillgrid-lab --consumption-plan-location centralindia \
  --runtime python --functions-version 4 --name skillgrid-func-unique --storage-account skillgridlabstore
az webapp up --name skillgrid-web-unique --resource-group rg-skillgrid-lab --runtime "PYTHON:3.11"
```

## Under the hood

App Service runs on **hidden workers** in scale unit; Functions consumption on **dynamic workers** per invoke. **Always On** (paid plans) avoids idle sleep for WebJobs—know billing implication. **Kudu** console debugging is legend in campus labs; production issues still belong in Application Insights traces with correlation IDs.

Indian example: **alumni donation page** on App Service with Functions sending UPI webhook acknowledgements—scale on Giving Day without sizing a giant VM.

> warn: **Consumption Functions cold start** can blow SLA for sub-second QR validation—use Premium or App Service if demo demands it.

> tip: Position against AWS: **App Service ≈ Elastic Beanstalk / partial ECS vibe**; **Functions ≈ Lambda**—mapping scores interview half-marks.

## Interview angle

State **when VM still required**: custom kernel module, legacy EXE, GPU driver control. State **App Service limits**: long-running background compute better on **Container Apps** or VM.

Link **cloud-models**: App Service is textbook **PaaS**—runtime patched, you own application bugs and session secrets; Functions add **event granularity** similar to AWS Lambda placement questions.

?? Deployment slots mainly enable? | Cheaper storage | Staged release with swap* | DNS caching | Blue/green style releases.
?? Functions consumption plan billing? | Fixed monthly only | Per execution + consumption* | Per VM hour | Pay when code runs.
?? Entra auth on App Service reduces? | Need for HTTPS | Custom OAuth boilerplate for org users* | Blob cost | Built-in identity integration.

Q: App Service Plan vs Function Consumption—who picks what?
A: Steady always-on web → **App Service Plan**; spiky event glue code → **Functions Consumption**—cost and cold-start trade-offs drive choice.
T: Azure