#!/usr/bin/env bash
# What CI checks: the agent profile and the skills are well formed, the profile skill matches agents/<profile>/AGENT.md,
# and brok installs the shard and lists every skill. Needs brok 0.37 or newer and jq on PATH.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
fail() { echo "error: $*" >&2; exit 1; }
name="$(jq -r .name "$root/shard.json")"
profile="${name#agent-}"

frontmatter() { sed -n '2,/^---$/p' "$1"; }
check_md() { # file, expected name
  [ "$(sed -n 1p "$1")" = "---" ] || fail "$1: no frontmatter"
  local head; head="$(frontmatter "$1")"
  [ "$(sed -n 's/^name: *//p' <<<"$head" | tr -d "\"'")" = "$2" ] || fail "$1: the frontmatter name must be $2"
  grep -q '^description: .' <<<"$head" || fail "$1: no description"
}

[ -f "$root/LICENSE" ] || fail "no LICENSE"
[ "$(ls -1 "$root/agents")" = "$profile" ] || fail "agents/ must hold exactly one profile, $profile"
check_md "$root/agents/$profile/AGENT.md" "$profile"
[ -f "$root/skills/$profile/SKILL.md" ] || fail "no skills/$profile/SKILL.md (the profile as a skill)"
# The profile skill is the same text as AGENT.md, so agents that only read skills get the same role.
diff -q "$root/agents/$profile/AGENT.md" "$root/skills/$profile/SKILL.md" >/dev/null \
  || fail "skills/$profile/SKILL.md differs from agents/$profile/AGENT.md: copy AGENT.md over it"
for dir in "$root"/skills/*/; do
  skill="$(basename "$dir")"
  check_md "$dir/SKILL.md" "$skill"
  grep -q "\`$skill\`" "$root/README.md" || fail "README.md does not mention the skill $skill"
done

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
export BROK_CONFIG_DIR="$work/config" BROK_MODELS_DIR="$work/models" NO_COLOR=1
mkdir "$work/workspace" && cd "$work/workspace"
brok init --yes --isolated --skip-model --no-agent --no-llm --no-integrations >/dev/null
brok shard install "$root" --yes >/dev/null
skills="$(brok skill list)"
for dir in "$root"/skills/*/; do
  grep -q "$(basename "$dir") .*shard:$name" <<<"$skills" || fail "brok does not list $(basename "$dir")"
done
echo "ok"
