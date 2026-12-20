---
number: "0005"
title: Share Go code through one common module
status: Accepted
date: 2026-12-20
accepted_by: djfurman
supersedes: []
---

# 0005: Share Go code through one common module

## Context

Components need some identical behavior, such as money arithmetic and telemetry
setup. Copies of that code drift apart. Too much shared code has the opposite
problem: it couples components that should change separately.

## Decision

- Shared Go code lives in `components/common/`, one Go module with no `cmd/`,
  Dockerfile or release of its own.
- Code belongs there only if at least two components need it, or if it must be
  identical everywhere, as money arithmetic must.
- It never contains a domain's business rules, data access for a component's
  store, or messages between components. Messages belong in `proto/`.
- Packages are named for what they do, such as `common/money`. Names like `util`
  or `helpers` are not used.
- `common` never imports a component.
- Each component's `go.mod` points to `../common` with a `replace` directive, so
  a component always builds against `common` from the same commit.
- `go.work` is committed for local development. CI sets `GOWORK=off`.

## Alternatives

- **Copy code into each component:** no coupling, and still right for small
  helpers, but unsafe where results must match.
- **One module per shared package, versioned separately:** components upgrade at
  their own pace, but every change needs a release and upgrades.
- **`go.work` without `replace`:** less setup, but `go mod tidy` fails because
  `common` is not published.

## Consequences

- A fix in `common` reaches every component in one commit.
- A change to `common` rebuilds and republishes every Go component, and a
  breaking change must update all of them together.
- Components in other languages cannot use it. They must reimplement the
  behavior and pass the same test cases.

## Evidence

- Go, [go.work files][gowork]: committing `go.work` is "generally inadvisable",
  partly because CI may test the wrong dependency versions. It makes sense "when
  the modules in a repository are developed exclusively with each other", which
  is the case here. `GOWORK=off` in CI addresses the concern.
- Go, [Package names][names]: "Packages named `util`, `common`, or `misc` provide
  clients with no sense of what the package contains." Here `common` is only the
  module's directory, never a package.
- Rob Pike, [Go Proverbs][proverbs]: "A little copying is better than a little
  dependency."
- **Tested** with Go 1.27.5 on a sample component: `go mod tidy` fails with only
  `go.work` and succeeds with `replace`, with or without `go.work`.

[gowork]: https://go.dev/ref/mod#go-work-file
[names]: https://go.dev/blog/package-names
[proverbs]: https://go-proverbs.github.io/
