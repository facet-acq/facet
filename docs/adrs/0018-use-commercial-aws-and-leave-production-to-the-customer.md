---
number: "0018"
title: Use commercial AWS and leave production to the customer
status: Accepted
date: 2026-12-20
accepted_by: djfurman
supersedes: []
---

# 0018: Use commercial AWS and leave production to the customer

## Context

FACET needs AWS environments for building, testing and rehearsing releases.
Public institutions are expected to want control of their own production
environment. Where it runs depends on the customer: US federal customers, for
example, are likely to use AWS GovCloud (US).

## Decision

- The project manages three environments, all in commercial AWS:
  - **support:** shared services such as the container registry
  - **qa:** testing of candidate releases
  - **prod-mirror:** a rehearsal of the customer's production setup
- The customer owns and operates its production environment, such as GovCloud
  for US federal customers. The project does not manage resources or hold
  credentials there.
- Every project-managed environment is defined in OpenTofu under
  `infra/<environment>/`. The support environment, including all ECR setup, is
  in `infra/support/`.

## Alternatives

- **Run everything in the customer's environment:** closest to production, but
  differs for each customer and puts the project inside an environment the
  customer is expected to control.
- **Manage the customer's production environment for them:** simpler handoff, but
  brings their access and compliance obligations onto the project.

## Consequences

- The project can build and test without access to a customer environment.
- Responsibility changes hands at a clear point: the published container images.
- Images must be delivered to each customer's environment. ECR cannot replicate
  to GovCloud, so that case needs a separate copy step. Its design is still open.
- prod-mirror cannot be an exact copy of every customer's production. Differences,
  such as GovCloud services, endpoints and ARNs, must be handled in configuration
  and tested by the customer.
- Only non-production data belongs in these environments.

## Evidence

- AWS, [GovCloud compared to standard Regions][govcloud]: GovCloud Regions are
  physically isolated, logically network-isolated from other Regions, and use
  separate authentication.
- AWS, [ECR private image replication][replication]: "Cross-Region replication
  is not supported between AWS partitions."
- **Assumption:** customers will want to control their own production environment.
  No customer has confirmed this yet. Revisit this ADR if one asks otherwise.

[govcloud]: https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-differences.html
[replication]: https://docs.aws.amazon.com/AmazonECR/latest/userguide/replication.html
