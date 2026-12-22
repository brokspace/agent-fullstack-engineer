# AGENTS.md

Operating guide for coding agents and contributors working in `brokspace/agent-fullstack-engineer`: an official Brokspace agent profile
shard. Markdown only: no code runs, no permissions.

## Layout

```text
agents/fullstack-engineer/AGENT.md    the profile, source of truth
skills/fullstack-engineer/SKILL.md    byte-for-byte copy of AGENT.md (the profile as a skill)
skills/feature-slice/, skills/api-contract/   the skills that go with the profile
scripts/check.sh      what CI runs (needs brok 0.37 or newer and jq on PATH)
shard.json            manifest
```

## Rules

- Edit `agents/fullstack-engineer/AGENT.md`, then copy it over `skills/fullstack-engineer/SKILL.md`. The frontmatter `name` matches the folder.
- Keep the content original. Anything drawn from a third-party source is credited in README.md with its license.
- Every user-visible change goes in CHANGELOG.md (Unreleased).

## Git workflow

Every change reaches `main` through `staging`, the default branch. Branch from staging, use Conventional
Commits with a `Co-Authored-By:` trailer naming the agent, run `scripts/check.sh`, open the pull request
against staging with the template filled in and turn on auto-merge. Never push to `staging` or `main`, open or
merge pull requests into `main`, or merge with `--admin`. Never weaken or skip a check.
