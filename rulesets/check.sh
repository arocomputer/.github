#!/bin/sh
# Compares Aro's organization rulesets on GitHub with the JSON beside this
# script, changing nothing. Editing the JSON has no effect on GitHub: make the
# change on GitHub too, then run this from a trusted checkout as an owner.
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

gh api orgs/arocomputer/rulesets > "$tmp/index"
for file in *.json; do
    name=$(jq -er '.name' "$file")
    id=$(jq -er --arg name "$name" '[.[] | select(.name == $name)] | if length == 1 then .[0].id else error("Missing or ambiguous ruleset: " + $name) end' "$tmp/index")
    gh api "orgs/arocomputer/rulesets/$id" | jq -S '{name,target,enforcement,bypass_actors,conditions,rules}' > "$tmp/actual"
    jq -S . "$file" > "$tmp/expected"
    diff -u "$tmp/expected" "$tmp/actual"
    echo "$name matches"
done
