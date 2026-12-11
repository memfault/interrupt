#!/bin/sh
# Cloudflare Pages build (run as `sh cloudflare_build.sh`, so POSIX sh only).
# Writes the site to _site/, the project's output directory, and installs a
# pinned Zola release if the build image has none.
set -eu

ZOLA_VERSION="${ZOLA_VERSION:-0.22.1}"
if ! command -v zola >/dev/null 2>&1; then
  curl -sSfL -o /tmp/zola.tar.gz \
    "https://github.com/getzola/zola/releases/download/v${ZOLA_VERSION}/zola-v${ZOLA_VERSION}-x86_64-unknown-linux-gnu.tar.gz"
  tar -xzf /tmp/zola.tar.gz -C /tmp
  PATH="/tmp:${PATH}"
  export PATH
fi
zola --version

if [ -n "${CF_PAGES_BRANCH:-}" ] && [ "${CF_PAGES_BRANCH}" != "master" ]; then
  # Preview deployments include drafts, like the old _config_preview.yml
  zola build --drafts --base-url "${CF_PAGES_URL}" --output-dir _site --force
else
  zola build --output-dir _site --force
fi
