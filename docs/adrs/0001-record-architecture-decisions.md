---
number: "0001"
title: Record architecture decisions
status: Accepted
date: 2026-12-20
accepted_by: djfurman
supersedes: []
---

# 0001: Record architecture decisions

## Context

FACET is developed by people and AI agents working in one repository. Both need
to know why the system is shaped as it is, not only what it looks like today.
Reasons kept in conversations or private notes are lost to the next reader.

## Decision

- Each architecturally significant decision is one Markdown file in
  `docs/adrs/`, named `NNNN-short-title.md` and numbered in sequence.
- Frontmatter records the number, title, status, date, any ADR it supersedes and,
  once accepted, the GitHub username of the maintainer who accepted it.
- The body has five sections: Context, Decision, Alternatives, Consequences and
  Evidence.
- Status is Proposed, Accepted or Superseded. Only a maintainer accepts an ADR.
- An accepted decision is not rewritten. A new ADR supersedes it, and the old
  file stays with its status updated.
- Adding, changing or removing a domain or component, or changing how they
  interact, requires an ADR. One consolidated ADR covers the initial
  scaffolding. Routine code changes do not need one.
- Evidence links to primary sources or describes tests that were run. Anything
  unverified is labeled as an assumption.

## Alternatives

- **MADR template:** more complete, with fields such as decision drivers and
  people consulted. Rejected as more structure than this project needs now.
- **A wiki or external documents:** easier to edit, but not versioned or
  reviewed with the code, and harder for agents to find.
- **Commit messages and pull requests only:** no extra files, but decisions are
  scattered and their current status is unclear.

## Consequences

- Decisions are reviewed and versioned alongside the code they affect.
- Agents can read frontmatter to find the decisions currently in force.
- Structural changes take slightly longer because they need a written reason.
- Parallel branches can claim the same number. The later one to merge renumbers.

## Evidence

- Michael Nygard, [Documenting Architecture Decisions][nygard]: describes short,
  numbered records kept with the project, and keeping reversed decisions marked
  as superseded. This format adapts it by adding Alternatives and Evidence.
- [MADR][madr]: the alternative template considered.

[nygard]: https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions
[madr]: https://adr.github.io/madr/
