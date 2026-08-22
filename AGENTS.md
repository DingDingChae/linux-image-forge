<!-- Mirror of shared agent instructions. Sanitized: no private paths, usernames, hosts, or tokens. -->

This file mirrors the shared agent instructions for this repository. It is refreshed whenever the canonical instructions change. Do not edit this copy expecting changes to propagate; edit the canonical source instead.

## Key rules for this repository

- Always pull the remote before starting work in any Git checkout.
- Use `git` CLI for local operations and `gh` CLI for GitHub operations.
- Commit author is Claude Fable 5 with the Co-Authored-By trailer.
- Write bilingual English + Cantonese commit messages.
- Every task that changes this repository ends with the work merged into the default branch and pushed.
- Preserve unrelated work; never discard uncommitted changes.
- Run focused tests for changed code before committing.
- Keep README.md, ROADMAP.md, and HANDOFF.md accurate.
- Update the landing page and documentation site in the same task that changes behavior.
- Never commit secrets, credentials, tokens, or signing keys.
- Code signing is permanently prohibited for every project.
- Every Windows installer uses genuine Squirrel.Windows.
- Every user-facing app implements all universal feature contracts.
- Every repository root carries build.bat and build.sh.
- Every repository root carries download-dependencies.bat and download-dependencies.sh.
- Every release states line counts, dim-sum code names, and end-to-end workflow timing.
- GitHub Actions runs no tests and no lint. Workflows build, package, and publish releases only.
- Every push and workflow_dispatch publishes exactly one new, uniquely tagged, non-draft GitHub Release.
