#!/usr/bin/env bash
# Point the integration tests at the Kubernetes releases upstream still
# maintains, one kind node image each (the newest patch release).
#
#   tools/gen/update-k8s-matrix.sh
#
# Rewrites the `k8s:` matrix line in .github/workflows/integration.yaml
# and prints the releases. Release dates come from endoflife.date and node
# images from Docker Hub (kindest/node). The weekly k8s-release workflow
# runs this; it's safe to run by hand too.
set -euo pipefail
cd "$(dirname "$0")/../.."

workflow=.github/workflows/integration.yaml
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

curl -fsSL -o "$tmp/eol.json" https://endoflife.date/api/kubernetes.json
curl -fsSL -o "$tmp/tags.json" \
  'https://hub.docker.com/v2/repositories/kindest/node/tags?page_size=100'

images=$(python3 -I - "$tmp/eol.json" "$tmp/tags.json" <<'EOF'
import datetime, json, re, sys

today = datetime.date.today().isoformat()
cycles = json.load(open(sys.argv[1]))
maintained = [c["cycle"] for c in cycles
              if c["eol"] is not True and (c["eol"] is False or c["eol"] > today)]

tags = [t["name"] for t in json.load(open(sys.argv[2]))["results"]]
best = {}
for tag in tags:
    m = re.fullmatch(r"v(1\.\d+)\.(\d+)", tag)
    if m and (m.group(1) not in best or int(m.group(2)) > best[m.group(1)][0]):
        best[m.group(1)] = (int(m.group(2)), tag[1:])

key = lambda r: int(r.split(".")[1])
for release in sorted(maintained, key=key):
    if release in best:
        print(best[release][1])
    else:
        print(f"no kindest/node image for {release} yet; skipping it",
              file=sys.stderr)
EOF
)

if [ -z "$images" ]; then
  echo "found no maintained releases with kind node images" >&2
  exit 1
fi

list=$(printf "'%s', " $images)
list="[${list%, }]"
sed -E -i.bak "s/^( +k8s: ).*/\1$list/" "$workflow"
rm -f "$workflow.bak"
grep -qF "k8s: $list" "$workflow" || {
  echo "could not update the matrix in $workflow" >&2
  exit 1
}
echo "Integration tests run on: $list"
