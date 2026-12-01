#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
temporary=
trap 'if [[ -n "$temporary" ]]; then rm -f -- "$temporary"; fi' EXIT
while IFS=$'\t' read -r file digest url; do
  if [[ -f "$file" ]] && printf '%s  %s\n' "$digest" "$file" | sha256sum --status -c -; then
    continue
  fi
  mkdir -p "$(dirname "$file")"
  temporary=$(mktemp "${file}.XXXXXX")
  curl --fail --silent --show-error --location --retry 2 --output "$temporary" "$url"
  printf '%s  %s\n' "$digest" "$temporary" | sha256sum -c -
  mv -- "$temporary" "$file"
  temporary=
done < descargas.tsv
if [[ ! -x bin/Rhubarb-Lip-Sync-1.14.0-Linux/rhubarb ]]; then
  unzip -oq .cache/rhubarb.zip -d bin
fi
