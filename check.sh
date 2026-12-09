#!/usr/bin/env bash
# Check the catalog and look for secrets or personal details before anything is published.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
status=0
fail() { echo "FAIL: $1" >&2; status=1; }

listed=$(jq -r '.plugins[]|[.name,.source,.description]|@tsv' .claude-plugin/marketplace.json | sort)
actual=$(for f in plugins/*/plugin.json; do
  jq -r --arg s "./$(dirname "$f")" '[.name,$s,.description]|@tsv' "$f"
done | sort)
[ "$listed" = "$actual" ] || fail "marketplace.json doesn't match the plugin folders"

# GitHub, OpenAI/Anthropic, AWS and Google keys, and private key files
grep -rnIlE --exclude-dir=.git --exclude=check.sh 'gh[pousr]_[A-Za-z0-9]{30}|github_pat_|sk-[A-Za-z0-9_-]{20}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{30}|BEGIN [A-Z ]*PRIVATE KEY' . \
  && fail "possible secret in the files above"
# Home folders, private network addresses and email addresses (git@github.com is fine)
grep -rnIE --exclude-dir=.git --exclude=check.sh '/home/|/Users/|(192\.168|10\.[0-9]+)\.[0-9]+\.[0-9]+|[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[a-z]{2,}' . | grep -v 'git@github\.com' \
  && fail "personal detail in the lines above"

[ $status = 0 ] && echo "OK"
exit $status
