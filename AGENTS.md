# Agent instructions

## Scope

FACET is a *federated* system, not a *federal* one. It automates procure-to-pay
for any public institution.

- Keep domains, components and interfaces neutral across jurisdictions.
- Treat regulations as jurisdiction-specific rules. FAR and DFARS are one set;
  a state's or another nation's are equally valid.
- Write "public procurement", not "federal procurement", unless the text is
  specifically about US federal rules or systems.

## Public content

This repository is public. Treat every commit, commit message, ADR, issue and
pull request as published. Never include:

- Commercial, pricing or business-model information. License ADRs cover only
  the license itself.
- Personal background about contributors.
- Private working drafts, including quoting, citing or naming them.
- AWS account numbers, or any ARN or registry address that contains one.
- Credentials, state files or variable files.

Stage files by name instead of using `git add -A`, and review the staged diff
before every commit.

## README.md and INDEX.md

- `README.md` describes how to use a directory and its subdirectories. It does
  not list the files stored there.
- `INDEX.md` lists the files stored in a directory, one line each, with enough
  detail to choose which to open. Create one wherever a directory holds a
  collection, such as `docs/adrs/`.
- To find something, read `INDEX.md` first, then open only the files you need.
- Update `INDEX.md` in the same commit that adds, renames or removes a file it
  lists, or changes that file's status.

## Generated text

- Keep all generated text as concise as possible, including documentation, ADRs,
  comments, commit messages and replies.
- Always include references to actual documentation, preferring primary sources.
- Open each reference and confirm it supports the claim. Never cite from memory.
- If no documentation exists, say so and label the claim as an assumption.
