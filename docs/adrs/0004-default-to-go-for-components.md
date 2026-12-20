---
number: "0004"
title: Default to Go for components
status: Accepted
date: 2026-12-20
accepted_by: djfurman
supersedes: []
---

# 0004: Default to Go for components

## Context

Some existing payment systems depend on batch processing. In MOCAS, a US
Department of Defense contract payment system, most documents are not fully
processed until a batch cycle runs. FACET aims for near real time. Going faster
than that is unlikely to add value.

Our hypothesis is that Go can model the whole process accurately, and that one
main language simplifies administration. The right tool still wins where Go is a
poor fit.

## Decision

- Components are written in Go unless another language clearly fits better:
  - **Web UIs:** Node.js, calling API services
  - **Data jobs:** Python, where its ecosystem helps
  - **Extremely time-sensitive work:** Rust; none is known today
- Java is used only if nothing else can solve the problem sensibly. This is a
  maintainer preference, not a technical finding.
- A component's ADR states its language and, if it is not Go, why.
- `facetctl` and CI pipelines are written in Go.
- Each Go component is its own module and ships as one static binary, built with
  `CGO_ENABLED=0`, in a distroless container. Other languages use the distroless
  image for their runtime where one exists.
- Monetary amounts never use floating-point types in any language.

## Alternatives

- **Go only:** simplest to run, but forces a poor fit for web UIs and some data
  work.
- **Any language per component:** most freedom, but multiplies the toolchains to
  maintain.

## Consequences

- Most components share one scaffold, build and set of checks. Each further
  language needs its own when first used.
- Containers hold little beyond the application, which reduces attack surface.
  It does not remove vulnerabilities in our code, its dependencies or the Go
  standard library, so CI must scan for those.
- Distroless images have no shell, so debugging relies on telemetry or separate
  debug images.
- Go has no built-in decimal type, so `components/common` must provide one tested
  money type with explicit rounding.

## Evidence

- Distroless, [README][distroless]: images contain only the application and its
  runtime dependencies, with no shell or package manager. Static, Node.js and
  Python images are available.
- Go, [cgo][cgo]: `CGO_ENABLED=0` disables cgo, and with it C dependencies.
- Go, [Vulnerability management][vuln]: `govulncheck` reports known
  vulnerabilities that the code actually calls.
- Go, [math/big][big]: provides arbitrary-precision integers and rationals.
- **Hypothesis:** Go can model the whole process accurately. Revisit this ADR if
  a domain proves otherwise.
- DCMA, [MOCAS modernization RFI][rfi] (2022), attachment
  `MOCASMod-RFI2022.pdf`, PDF p. 13: "For most documents, only validation edits
  are performed when entered into MOCAS. The full processing does not occur until
  the batch cycle."
- PIEE, [Enhancements by release][piee], v6.8.0 (2020), PDF p. 78: contract
  closeout "errors after an overnight MOCAS system cycle".
- GAO, [AIMD-96-82][gao] (1996): "when no errors or rejections occurred,
  prevalidation took about 3 days". This is one payment step, for large payments,
  and GAO does not attribute the time to batch processing.
- **Assumption:** a payment that passes through several batch cycles takes
  several days because of them. Maintainer experience supports this, but no
  source we opened states it.

[distroless]: https://github.com/GoogleContainerTools/distroless/blob/main/README.md
[cgo]: https://pkg.go.dev/cmd/cgo
[vuln]: https://go.dev/doc/security/vuln/
[big]: https://pkg.go.dev/math/big
[rfi]: https://sam.gov/opp/05b70d6553024dfbb059c576824a240a/view
[piee]: https://cac.piee.eb.mil/wbt/portal/documents/PIEEEnhancementsByRelease.pdf
[gao]: https://www.govinfo.gov/content/pkg/GAOREPORTS-AIMD-96-82/html/GAOREPORTS-AIMD-96-82.htm
