---
id: cc-vpc
title: VPCs, subnets and firewalls
level: 2
minutes: 15
module: Part 2: Identity and network
---
After IAM comes **where packets may flow**. A **Virtual Private Cloud (VPC)** is your private address space in a public provider: subnets, routes, and firewalls model the same LAN design your CN syllabus drew on paper—except the wires are software-defined and mistakes become **SSH timeouts** five minutes before a viva demo.

## Why VPCs matter

Every serious workload—campus ERP API, ML batch job, database—sits in a network you control. Default VPCs get you started; production asks for **public subnets** (load balancers) and **private subnets** (databases without public IPs). Placement panels love “**three-tier architecture**” sketched in one minute.

| Piece | AWS | GCP | Azure |
|---|---|---|---|
| Virtual network | VPC | VPC network | Virtual Network (VNet) |
| Subdivision | Subnet per AZ | Subnet (regional) | Subnet |
| Instance firewall | Security Group (stateful) | VPC firewall rules | NSG (stateful) |
| Edge ACL | NACL (stateless, optional) | Hierarchical firewall policies | NSG on subnet (ASGs group VMs inside NSG rules) |

## How it works

You pick a **CIDR** (e.g. `10.0.0.0/16`), carve **subnets** (`10.0.1.0/24` public, `10.0.2.0/24` private), attach an **internet gateway** or **Cloud NAT** for outbound-only private nodes, and attach **route tables** sending `0.0.0.0/0` to the right gateway.

**Security groups / firewall rules** allow least-open ports: `:443` to the world on the load balancer, `:5432` only from app subnet to RDS. Confusing **stateful** vs forgetting return traffic is the #1 lab bug when pinging a DB.

## Under the hood

Hypervisors implement **software bridges and overlays** (VXLAN-style) so your `10.0.x` never collides with another customer’s `10.0.x` on the same metal. **DNS hostnames** inside VPC resolve private instances for service discovery. **VPC peering / Private Service Connect / Private Link** join networks without public internet—common when a college SaaS talks to a partner’s payment VM.

Fest analogy: VPC is **the fenced ground**; subnets are **stall rows**; security groups are **bouncers at each stall** checking ticket type and port number.

```bash
# nocheck
aws ec2 describe-vpcs --query 'Vpcs[].{Id:VpcId,Cidr:CidrBlock}'
gcloud compute networks list
az network vnet list --query '[].{name:name, prefixes:addressSpace.addressPrefixes}'
```

> warn: **0.0.0.0/0 on SSH (port 22)** in a security group is a placement red flag and a real attack magnet. Use bastion, Session Manager, or VPN—and close the world.

> tip: Cloud-models **IaaS** reminder: you patch the OS **and** you design these routes; PaaS later hides some wires but not DNS or public exposure choices.

## Interview angle

Draw **public ALB → private app tier → private DB** in words. State which tier gets a public IP (usually none on DB). Mention **NAT** for private subnet updates without inbound internet.

?? Database subnet should usually? | Have public IP for convenience | Stay private; app tier connects* | Share password in Slack | No direct internet on data tier.
?? Stateful security group means? | Return traffic allowed for established sessions* | Blocks all egress | Replaces IAM | Tracks connection state for allow/deny.
?? NAT gateway role? | Host websites | Outbound internet from private subnets* | Replace DNS | Private instances initiate outbound without inbound.

Q: Why two subnet tiers for a simple college API?
A: **Defence in depth**: compromise of a web node should not expose database management ports to the entire internet. Exams reward the pattern even if scale is tiny.
T: Networking