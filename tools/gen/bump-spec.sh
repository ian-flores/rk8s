#!/usr/bin/env bash
# Move the generated classes to another Kubernetes release.
#
#   tools/gen/bump-spec.sh 1.37
#
# Downloads that release's OpenAPI spec, records the release in
# tools/gen/spec/VERSION, regenerates R/gen_*.R and NAMESPACE, and prints
# the classes added and removed, for NEWS. Class names already released
# keep their names (tools/gen/names.tsv), and tools/gen/since.tsv records
# the release each class and method first appeared in; see
# tools/gen/README.md.
set -euo pipefail

release=${1:?usage: tools/gen/bump-spec.sh <release, e.g. 1.37>}
if ! [[ $release =~ ^1\.[0-9]+$ ]]; then
  echo "release must look like 1.37, got '$release'" >&2
  exit 1
fi
cd "$(dirname "$0")/../.."

url="https://raw.githubusercontent.com/kubernetes/kubernetes/release-$release/api/openapi-spec/swagger.json"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

curl -fsSL -o "$tmp/swagger.json" "$url" || {
  echo "could not download the spec for $release from $url" >&2
  exit 1
}
grep '^export(' NAMESPACE | sort > "$tmp/before"
current=$(cat tools/gen/spec/VERSION 2>/dev/null || echo "$release")

# Record what each release in between added, for the "Added in" docs.
if [ "${current#1.}" -lt "${release#1.}" ]; then
  cp "$tmp/swagger.json" "$tmp/swagger-$release.json"
  Rscript tools/gen/since.R "$current" "$release" "$tmp"
fi

cp "$tmp/swagger.json" tools/gen/spec/swagger.json
printf '%s\n' "$release" > tools/gen/spec/VERSION
Rscript tools/gen/generate.R tools/gen/spec/swagger.json R

grep '^export(' NAMESPACE | sort > "$tmp/after"
strip() { sed -e 's/^export(//' -e 's/)$//'; }
added=$(comm -13 "$tmp/before" "$tmp/after" | strip)
removed=$(comm -23 "$tmp/before" "$tmp/after" | strip)

echo
echo "Generated classes now come from Kubernetes $release."
echo "Added:   $(printf '%s\n' "$added" | grep -c . || true) classes"
echo "Removed: $(printf '%s\n' "$removed" | grep -c . || true) classes"
stable_removed=$(printf '%s\n' "$removed" | grep -v -E 'V[0-9]+(alpha|beta)[0-9]+' | grep . || true)
if [ -n "$stable_removed" ]; then
  echo
  echo "Stable classes removed (check before releasing; usually a breaking change):"
  printf '  %s\n' $stable_removed
fi
if [ -n "$removed" ]; then
  echo
  echo "Removed alpha/beta API classes (APIs no longer served upstream):"
  printf '%s\n' "$removed" | sed -E 's/^(V[0-9]+(alpha|beta)[0-9]+).*/\1/; s/^([A-Z][A-Za-z]+)Api$/\1Api/' |
    sort | uniq -c | sed 's/^/  /'
fi
