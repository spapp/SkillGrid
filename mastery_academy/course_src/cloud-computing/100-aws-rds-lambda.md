---
id: cc-aws-managed
title: RDS, Lambda and API Gateway
level: 3
minutes: 16
module: Part 3: AWS in depth
---
Moving up from raw EC2, **managed services** shave operational toil—closer to cloud-models **PaaS**. **RDS** runs relational databases; **Lambda** runs event-sized code; **API Gateway** exposes HTTPS front doors. Together they host a **serverless placement API** that sleeps cheaply and spikes on results day without you sizing a 24×7 VM.

## Amazon RDS

**Relational Database Service** offers MySQL, PostgreSQL, MariaDB, Oracle, SQL Server, Db2 (plus Aurora MySQL/PostgreSQL). AWS patches the engine, manages backups, Multi-AZ failover. You still design schema, indexes, and connection limits.

| Choice | Note |
|---|---|
| Multi-AZ | Standby for failover, not read scale |
| Read replica | Scale reads, cross-region DR option |
| Parameter group | Tune `max_connections` etc. |

Put RDS in **private subnets**; security group allows only app tier. **Secrets Manager** rotates DB passwords—better than `.env` in Git.

## AWS Lambda

**Function-as-a-Service**: upload zip or container image; trigger on HTTP, S3 events, queues. Billing per **invoke + duration + memory**. **Cold start** latency matters for real-time games; less for overnight batch.

**Concurrency limits** protect account; **dead-letter queues** capture failures for debugging student code.

## API Gateway

**REST or HTTP APIs** map routes to Lambda (or HTTP backends). Handles **throttling**, API keys, JWT authorisers—exam mentions **usage plans** for partner integrations.

Architecture sketch: mobile app → API Gateway → Lambda → RDS Proxy → RDS. **RDS Proxy** pools connections so 5,000 concurrent Lambdas do not open 5,000 DB sockets.

## Under the hood

Lambda runs in **microVMs** reused when warm; **execution role** IAM permissions bound per function. VPC-attached Lambdas reach private RDS but need **NAT** or **VPC endpoints** for outbound access; the old per-invoke **ENI** cold-start penalty was removed in 2019.

```bash
# nocheck
aws lambda create-function --function-name fest-entry --runtime python3.12 \
  --role arn:aws:iam::123456789012:role/lambda-basic --handler app.handler \
  --zip-file fileb://function.zip --region ap-south-1
```

Indian hackathon pattern: QR check-in API on Lambda + DynamoDB (alternative to RDS) when judges want zero server patching—mention SQL vs NoSQL choice honestly.

**CloudWatch Logs** and **X-Ray** tie into the same managed story: when invocations fail during demo, logs show stack traces without SSH into a box. That operational difference—from EC2 journal tailing to centralized function logs—is a legitimate interview contrast point beyond buzzwords.

> warn: **Lambda in VPC without NAT** cannot reach public npm mirrors—plan endpoints or NAT costs.

> tip: Position RDS as **managed IaaS/PaaS hybrid**—you do not patch OS, you do tune queries.

## Interview angle

Contrast **Lambda vs EC2**: operational overhead, cost curve, duration limits (15 min max), statelessness. Know when **monolithic EC2** still wins (long WebSocket sessions, legacy JNI).

For semester viva, sketch **API Gateway throttle** protecting RDS during anonymous traffic—429 responses beat crashed database every time. Mention **RDS automated backup window** aligned to low-traffic night in IST, not US-default console suggestion.

?? RDS Multi-AZ primary goal? | Read scaling | High availability failover* | Cheaper storage | Standby promotion on primary failure.
?? API Gateway sits best? | Inside RDS | In front of Lambda/HTTP backends* | On EBS volume | Edge HTTP routing to compute.
?? Unlimited Lambda concurrency risk? | Free compute | Account throttling and DB meltdown* | Auto MFA | Protect downstream with limits/proxy.

Q: Why RDS Proxy with Lambda?
A: Functions scale out fast; databases choke on connection storms—**proxy pools** reuse connections safely.
T: AWS