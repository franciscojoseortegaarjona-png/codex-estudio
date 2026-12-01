#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export npm_config_cache="$PWD/.cache/npm"
export PIP_CACHE_DIR="$PWD/.cache/pip"
export UV_CACHE_DIR="$PWD/.cache/uv"
export DISABLE_TELEMETRY=1

npm ci --prefix node --ignore-scripts --no-audit --no-fund
npm ci --prefix remotion --ignore-scripts --no-audit --no-fund
python3 -m venv python/.venv
python/.venv/bin/python -m pip install --only-binary=:all: -r python/requirements.lock
python/.venv/bin/python -m pip check

if [[ ${1:-} == --torch ]]; then
  command -v uv >/dev/null
  python3 -m venv torch/.venv
  uv pip install --python torch/.venv/bin/python --only-binary=:all: --index-url https://download.pytorch.org/whl/cpu -r torch/requirements.lock
fi

mkdir -p .sources
while IFS=$'\t' read -r name commit url; do
  repo=".sources/$name"
  if [[ ! -d "$repo/.git" ]]; then
    git init -q "$repo"
    git -C "$repo" remote add origin "$url"
  fi
  if ! git -C "$repo" cat-file -e "$commit^{commit}" 2>/dev/null; then
    git -C "$repo" fetch --quiet --depth=1 "$url" "$commit"
  fi
  git -C "$repo" checkout --quiet --detach "$commit"
done < repositorios.tsv

cli=node/node_modules/.bin/skills
"$cli" add ./.sources/vercel-skills --skill find-skills -a codex -y
"$cli" add ./.sources/vercel-agent-skills --skill vercel-react-best-practices web-design-guidelines -a codex -y
"$cli" add ./.sources/remotion-skills --skill '*' -a codex -y
"$cli" add ./.sources/anthropic-skills --skill docx pptx xlsx pdf -a codex -y
"$cli" add ./.sources/marketingskills --skill seo-audit marketing-plan lead-magnets offers pricing -a codex -y
"$cli" add ./.sources/social-media-skills --skill reels-scripting hook-generator content-matrix -a codex -y
"$cli" add ./.sources/agent-video-toolkit/.claude/skills/ffmpeg --skill ffmpeg -a codex -y
diff -u skills-instaladas.txt <(find .agents/skills -mindepth 2 -maxdepth 2 -name SKILL.md -printf '%h\n' | sed 's@.*/@@' | sort)
