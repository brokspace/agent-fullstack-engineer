# agent-fullstack-engineer

An official Brokspace **Agent Profile** shard for the [Shard Hub](https://hub.brokspace.org): a senior full-stack engineer.
Agent profile: a senior full-stack engineer who ships small, tested, end-to-end changes across database, API and UI. Markdown only: no code runs, no permissions.

## What is inside

| Path | What it is |
|---|---|
| `agents/fullstack-engineer/AGENT.md` | The agent profile: identity, tone, expertise, how it works and its rules |
| `skills/fullstack-engineer/` | The same profile as a skill (`fullstack-engineer`), so agents that load skills get the role today |
| `skills/feature-slice/` | `feature-slice`: plan and deliver one feature as a thin, tested vertical slice |
| `skills/api-contract/` | `api-contract`: design or change an API and its data model without breaking clients |

## Install

```sh
brok shard install brokspace/agent-fullstack-engineer            # this workspace
brok shard install brokspace/agent-fullstack-engineer --global   # every workspace
brok skill export --skill fullstack-engineer --agent claude
```

## Profiles in the manifest

`shard.json` lists `skills` only. The `agents` field (directories of `AGENT.md` profiles) exists in brok-sdk 0.10, but
brok 0.38 still reads manifests with brok-sdk 0.8 and refuses it, and the Hub does not accept agent packages from
manifests yet. Until both do, the profile ships as the `fullstack-engineer` skill, a byte-for-byte copy of `agents/fullstack-engineer/AGENT.md`
(`scripts/check.sh` enforces it). When brok accepts `agents`, `"agents": ["agents"]` will be added in a minor release.

## Credits

Original content written for Brokspace. No third-party text is included.

## License

MIT, copyright (c) 2026 Brokspace. See [LICENSE](LICENSE).
