# SavingsGoal — agent rules

## Never push directly to `main`

No direct pushes to `main` (or `master`), by any route: `git push`, the
GitHub API/connector, or the web UI. No force pushes, no history rewrites.

The flow is always:

1. Branch from `main`'s head.
2. Push the branch, open a PR onto `main`.
3. Martin tests in game.
4. Merge the PR.
5. Release only by pushing a version tag (`.toc` bump + CHANGELOG entry
   with every version bump). The CurseForge workflow triggers on the tag.

## Local guardrail

Run once per clone:

```bash
bash scripts/setup-hooks.sh
```

That sets `core.hooksPath` to the committed `scripts/hooks/`, whose
`pre-push` hook blocks direct pushes to `main`/`master` and force pushes
(tag pushes still work). It is a tripwire, not enforcement —
`git push --no-verify` bypasses it and is for genuine emergencies only.
