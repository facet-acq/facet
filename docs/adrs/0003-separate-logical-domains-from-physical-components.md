---
number: "0003"
title: Separate logical domains from physical components
status: Accepted
date: 2026-12-20
accepted_by: djfurman
supersedes: []
---

# 0003: Separate logical domains from physical components

## Context

FACET covers the procure-to-pay process for public institutions. Two questions come up constantly: which
part of the business does something belong to, and what gets deployed? The
answers change for different reasons. Business areas follow regulation and
process, while deployables follow scale, security and operations. Using one
structure for both forces a change in one to disturb the other.

## Decision

- `domains/` is the authoritative location of the domain model. Where code and
  the model disagree, one of them must be corrected.
- A **domain** is a logical part of the procure-to-pay process, documented in
  `domains/<domain>/`. Nothing in `domains/` is deployed.
- A **subdomain** is a distinct area within a domain or another subdomain. Each
  is a directory inside its parent.
- Domains and subdomains form a namespace, written with dots: `alpha.one.two` is
  documented in `domains/alpha/one/two/`. A name only has to be unique within
  its parent.
- A namespace has at most five layers, counting the domain as the first.
- A **component** is physical: a deployable container in `components/<name>/`, as
  defined in [0002](0002-use-a-monorepo-with-deployable-components.md).
- Each domain and subdomain has a `README.md` that explains what it covers, what
  it leaves to others, and how it interacts with its neighbors.
- Every component belongs to exactly one domain. A domain may have no dedicated
  components if components owned by other domains provide its functions.
- The model must be complete. Each domain or subdomain lists its functions, and
  each function names the component that provides it or is marked as a gap.

## Alternatives

- **One directory tree for both, with components inside domains:** ownership is
  obvious from the path, but moving a component to another domain changes its
  path, module name and build.
- **A single level of subdomains:** simpler paths and names, but too shallow for
  the complexity of public procurement.
- **Unlimited depth:** most flexible, but deep trees are hard to navigate and
  usually mean a boundary is in the wrong place.
- **Components only, with no domain documentation:** less to maintain, but the
  business boundaries exist only in people's heads.

## Consequences

- Domains can be modeled and reviewed before any code exists.
- Gaps in coverage are visible, including in domains with no dedicated
  components.
- A component can be split, merged or replaced without redrawing the domain.
- The link between a component and its domain is not visible in its path, so it
  must be recorded as metadata and checked.
- Moving or renaming a subdomain changes the namespace of everything below it,
  and every reference to it must be updated.
- Domain documentation can drift from the code unless it is updated with it.

## Evidence

- Martin Fowler, [Bounded Context][fowler]: domain-driven design divides a large
  model into contexts and is explicit about how they relate. This is the main
  basis for the decision.
- Microsoft, [Identify microservice boundaries][boundaries]: "In general, the
  functionality in a microservice shouldn't span more than one bounded context."
  This supports giving each component a single owning domain.
- **Assumption:** business areas and deployables will change at different rates.
  This has not been measured here.
- **Undecided:** `domains/` may later include formal verification of a reference
  application. That would need its own ADR.
- The five-layer limit is a judgment, not a figure taken from a source.

[fowler]: https://martinfowler.com/bliki/BoundedContext.html
[boundaries]: https://learn.microsoft.com/en-us/azure/architecture/microservices/model/microservice-boundaries
