# Language

Always talk in ASD-STE100 Simplified Technical English.

# Comments

Do not add comments to code by default.

Only add one where a reader who understands the language would still be
surprised — a non-obvious constraint, a workaround for external behaviour, or
a reason a simpler approach does not work.

Never write comments that:

- restate what the code already says
- narrate the change or the session ("added this to fix...", "was previously...")
- label sections of an otherwise readable function

Keep the ones you do write to a line or two, describing the code as it is now.

# Tests involving time

When a test interacts with time (delays, timeouts, intervals, dates), use the
test framework's fake timers instead of real waits.

Do not use real `sleep` or `setTimeout` waits in tests.

# Git in worktrees

Run each git command alone, as `git -C <worktree path> ...`. The worktree
guard refuses a compound command that contains git (`cd ... && git ...`).

# Agent skills (usedetail/detail only)

When working in a checkout or worktree of `usedetail/detail`, the engineering
skills use files in `~/Projects/Tracking/detail/`, not the repo. Do not create
these files in the repo.

## Issue tracker

Issues are in Linear, team `DET`. Use the `linear-cli` binary with the
commands in `~/Projects/Tracking/detail/docs/agents/issue-tracker.md`, in
place of the repo's `linear-issues` skill (that skill documents a `linear`
binary that is not installed).

## Spec and ticket workflow

When you run `to-spec`, `to-tickets` or `implement-spec`, read
`~/Projects/Tracking/detail/CLAUDE.md` first.

## New worktrees

In a new subagent worktree, run `make dev_install` before you build or test.

## Diffs for review

Before you open PRs, push each branch without a PR
(`git push -u origin <branch>`). CI runs only on PRs and on pushes to `main`,
so a plain push starts no CI. Give the user the compare link for each branch:
`https://github.com/usedetail/detail/compare/<parent>...<branch>`.
Open the PRs with `av pr` when the user asks for them.

## Coding standards

Review agents apply `~/Projects/Tracking/detail/CODING_STANDARDS.md` to each
diff, together with the repo's `CLAUDE.md`.

## Triage labels

The five default labels, used as Linear labels. See
`~/Projects/Tracking/detail/docs/agents/triage-labels.md`.

## Domain docs

Single-context. `GLOSSARY.md` and `docs/adr/` are in
`~/Projects/Tracking/detail/`. See
`~/Projects/Tracking/detail/docs/agents/domain.md`.

# Agent Factory attention

During the `mattpocock-skills:implement` skill, when `AF_SESSION` is set,
run `af sessions attention --self --reason "<reason>"` as your last step
every time you stop and hand control back to the user:

- After the final commit: `implement finished: <one-line summary>`.
- When you stop early (to ask a question, on a blocker, or on a failure you
  cannot fix): `implement stopped: <what you need from the user>`.
