#!/usr/bin/env bash
# Cloudflare Pages build. Writes the site to _site/ (the project's output
# directory). Installs a pinned Zola release if the build image has none.
set -euo pipefail

ZOLA_VERSION="${ZOLA_VERSION:-0.22.1}"
if ! command -v zola >/dev/null 2>&1; then
  curl -sSfL "https://github.com/getzola/zola/releases/download/v${ZOLA_VERSION}/zola-v${ZOLA_VERSION}-x86_64-unknown-linux-gnu.tar.gz" \
    | tar -xz -C /tmp
  export PATH="/tmp:${PATH}"
fi

if [ -n "${CF_PAGES_BRANCH:-}" ] && [ "${CF_PAGES_BRANCH}" != "master" ]; then
  # Preview deployments include drafts, like the old _config_preview.yml
  zola build --drafts --base-url "${CF_PAGES_URL}" --output-dir _site --force
else
  zola build --output-dir _site --force
fi
