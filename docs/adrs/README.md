# Architecture decision records

This directory holds one file per architecturally significant decision. To find
a decision, start with [INDEX.md](INDEX.md).

## Using this directory

- Read the ADRs that apply before changing the structure they describe.
- Follow ADRs with status Accepted. Proposed ones are not in force yet, and
  Superseded ones are kept only for history.
- The format, and the rule for when an ADR is required, are in
  [0001](0001-record-architecture-decisions.md).

## Adding or changing a decision

1. Copy the structure of an existing ADR into `NNNN-short-title.md`, using the
   next free number and status Proposed.
2. Ask a maintainer to review it. Once they accept it, set the status to
   Accepted and `accepted_by` to their GitHub username.
3. Add it to `INDEX.md` in the same commit.
4. To reverse an accepted decision, write a new ADR that supersedes it, then
   update the old one's status and its index entry.
