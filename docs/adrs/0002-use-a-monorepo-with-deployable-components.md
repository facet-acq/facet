---
number: "0002"
title: Use a monorepo with components as the unit of deployment
status: Accepted
date: 2026-12-20
accepted_by: djfurman
supersedes: []
---

# 0002: Use a monorepo with components as the unit of deployment

## Context

FACET will consist of many services that exchange data through shared
interfaces. A change to an interface usually affects the services on both sides
of it. The services still need to be built, versioned and deployed separately.

## Decision

- All FACET code, interface definitions, infrastructure and documentation live
  in this one repository.
- A component is the unit of deployment. Each one is a directory,
  `components/<name>/`, that builds one container image from one or more
  associated codebases.
- `components/common/` is the one exception. It holds shared code and is never
  deployed by itself.
- Each component is versioned and released separately. Sharing a repository does
  not mean sharing a release.

## Alternatives

- **One repository per component:** strong isolation and simple access control,
  but an interface change needs coordinated pull requests and releases.
- **One repository with a single deployable:** simplest to run, but every change
  redeploys everything and parts cannot scale or fail separately.

## Consequences

- An interface and every component that uses it can change in one pull request.
- People and agents can see the whole system in one checkout.
- CI must work out which components a change affects, or builds slow down as the
  repository grows.
- Nothing in a monorepo prevents tight coupling, so isolation between components
  needs its own rules and checks.
- Read access covers the whole repository. Code that must be restricted cannot
  live here.

## Evidence

- Go, [Managing module source][go-source]: several modules can be published from
  one repository and versioned separately.
- Go, [Multi-module workspaces][go-work]: `go.work` lets modules in one checkout
  be built and run together.
- **Assumption:** interface changes will often span components. No components
  exist yet, so this has not been measured.

[go-source]: https://go.dev/doc/modules/managing-source
[go-work]: https://go.dev/doc/tutorial/workspaces
