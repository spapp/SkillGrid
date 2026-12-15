---
id: cm-iaas-when
title: When IaaS wins (and when it does not)
level: 2
minutes: 14
module: Part 2: IaaS in depth
---
Choosing IaaS is a **trade-off**: control and familiarity versus operational work. Final-year teams love IaaS because it feels like “our server,” but faculty auditors ask who patches it before NAAC visits. Knowing **when** to insist on VMs—and when to walk past them toward PaaS or SaaS—separates architecture answers from acronym bingo in placements.

The decision is rarely ideological. A college ERP that only runs on an old Windows build is telling you the cloud shape; a greenfield fest QR app is telling you something else entirely.

## When IaaS is a good fit

| Situation | Reason |
|---|---|
| Legacy app needs specific OS | PaaS runtimes may not support it |
| You need root access | Install agents, custom firewall |
| Predictable long-running workloads | Reserved instances can save money |
| Hybrid cloud with on-prem VPN | Site-to-site VPN / Direct Connect to college data centre (VPC peering only links VPCs) |

## When to avoid staying on raw IaaS

| Situation | Better direction |
|---|---|
| Simple CRUD web app | PaaS (App Service, Cloud Run) |
| Team has no ops skills | PaaS or SaaS |
| Only static site | Object storage + CDN (still IaaS building blocks, less ops) |
| Email for whole org | SaaS (Workspace), not your own Postfix VM |

| Signal you hear in meetings | Likely direction |
|---|---|
| “USB dongle licence” | IaaS or stay on-prem first |
| “We have two devs and a demo Friday” | PaaS |
| “500 faculty need mail tomorrow” | SaaS |

## How it works

**Lift-and-shift** usually means exporting a disk image or reinstalling on a same-shaped VM, then re-pointing DNS—fast politically, expensive long-term if nobody refactors. **Right-sizing** starts with metrics: if CPU stays under ten percent, a smaller instance saves real rupees for a startup paying from placement stipends. **Reserved capacity** commits you to one or three years in exchange for lower hourly rates—sensible for a always-on alumni portal, wasteful for a hackathon prototype. Auto-scale groups watch load balancer health and add VMs when latency rises during fest registration; without scale-**in**, you pay for Sunday’s crowd all week. FinOps is not optional trivia—it is how principals interpret the cloud bill.

## Cost story (simplified)

Imagine a fest registration spike: 500 registrations in one hour, then idle for months.

- **On-prem:** Server sits idle; electricity + depreciation anyway.
- **IaaS:** Scale up for fest weekend; scale down Monday; pay for peak hours only — if you **automate** shutdown.

A training-and-placement cell running a résumé upload spike for one week each semester fits the same curve. The mistake is treating cloud as automatically cheaper; it is **more flexible**, and cost follows discipline.

> warn: Without auto-scaling and shutdown discipline, cloud bills can exceed on-prem. **FinOps** is a real job title.

> tip: In vivas, pair every “we chose IaaS” with **one constraint**—legacy OS, dongle, root access, or VPN to campus—not with “because AWS is popular.”

## Compare to hostel analogy

IaaS = you rented the **building block room** and brought your own furniture, Wi‑Fi router, and housekeeping schedule.

## Interview angle

Use a two-step answer: name the constraint, name the model. Offer a **phase-two** path (“VM now, containerize after fest”) to sound mature without over-engineering a 48-hour hackathon.

?? A monolithic Java 8 app with a licence dongle driver — likely first cloud step? | SaaS only | IaaS VM matching old OS* | Delete the app | Odd dependencies often force VM-style IaaS first.
?? Who should own patching in a two-person startup on EC2? | Nobody | The cloud CEO | Your team* | Small teams on IaaS are still responsible unless they buy managed layers.

Q: Name one Indian region benefit of IaaS for a college app storing student data.
A: Deploy in a **local region** (e.g. Mumbai) so latency is lower and data residency discussions are simpler with management and parents.
T: IaaS