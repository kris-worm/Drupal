#!/usr/bin/env bash
# Install Drupal Standard profile, enable JSON:API, and confirm anonymous article read.
# Run inside DDEV:  ddev exec bash scripts/bootstrap-site.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [[ ! -f web/index.php ]]; then
  echo "Run 'composer install' first (or ddev start to trigger the post-start hook)."
  exit 1
fi

DRUSH="${ROOT}/vendor/bin/drush"
if [[ ! -x "$DRUSH" ]]; then
  echo "Drush not found. Add it with: composer require drush/drush:^13"
  composer require drush/drush:^13 --no-interaction
  DRUSH="${ROOT}/vendor/bin/drush"
fi

if "$DRUSH" status --field=bootstrap 2>/dev/null | grep -q Successful; then
  echo "Site already installed; enabling JSON:API and syncing permissions."
else
  "$DRUSH" site:install standard \
    --site-name="WeChat MVP API" \
    --site-mail=admin@example.com \
    --account-name=admin \
    --account-pass=admin \
    --yes
fi

"$DRUSH" en jsonapi serialization -y
"$DRUSH" role:perm:add anonymous 'access content' 2>/dev/null || true
"$DRUSH" cache:rebuild

echo ""
echo "Sample articles (create one in /admin or use devel):"
echo "  ${DDEV_PRIMARY_URL:-http://127.0.0.1}/jsonapi/node/article"
echo ""
echo "Try:"
echo "  curl -sS -H 'Accept: application/vnd.api+json' \"\${DDEV_PRIMARY_URL:-https://drupal-mp.ddev.site}/jsonapi/node/article\""