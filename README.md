# Drupal 11 API — WeChat Mini Program backend

Headless **Drupal 11** backend for the [Mini Program Trial](https://github.com/kris-worm/Drupal) project: **JSON:API** read access to **Article** content for anonymous clients (MVP). WeChat login and the mini program client are **Phase 2** (requires AppID).

## Requirements

| Component | Version |
|-----------|---------|
| PHP | **8.3+** |
| Composer | 2.x |
| Database | MariaDB 10.6+ / MySQL 8+ / PostgreSQL 16+ |
| Web server | Nginx or Apache → `web/` document root |

## Quick start (DDEV)

```bash
git clone https://github.com/kris-worm/Drupal.git
cd Drupal
ddev start                    # runs composer install if web/ is empty
ddev exec bash scripts/bootstrap-site.sh
ddev launch /jsonapi/node/article
```

Default admin after bootstrap: `admin` / `admin` (change locally only).

### Verify JSON:API (anonymous)

```bash
curl -sS -H 'Accept: application/vnd.api+json' \
  'https://drupal-mp.ddev.site/jsonapi/node/article' | jq .
```

Create a test article at `/admin/content` → Add content → Article, then repeat the curl. You should see `data[]` entries with `type: node--article`.

## Permissions (MVP)

Anonymous users need only:

| Permission | Why |
|------------|-----|
| **`access content`** | Entity access for **published** nodes over JSON:API |

JSON:API ships **read-only** (`jsonapi.settings: read_only: true`). Do not grant anonymous write, user administration, or unpublished content permissions.

The **Standard** install profile already assigns `access content` to anonymous; `bootstrap-site.sh` ensures JSON:API is enabled.

## Environment variables

Copy `.env.example` → `.env` for docker-compose. For production, set in the host environment or `web/sites/default/settings.local.php` (see `settings.local.php.example`):

| Variable | Phase | Purpose |
|----------|-------|---------|
| `WECHAT_APP_ID` | 2 | Mini program AppID |
| `WECHAT_APP_SECRET` | 2 | Server-side WeChat secret |
| `WECHAT_JWT_SECRET` | 2 | Token signing |
| `DRUPAL_DB_*` | 1 | Database connection |

Never commit real WeChat secrets.

## Custom code

- `web/modules/custom/wechat_miniprogram/` — **stub only** (TODO until AppID exists).

## Production deployment (new host)

Assumptions:

1. Fresh Linux VM or container platform with PHP **8.3+** extensions: `gd`, `pdo_mysql` (or pgsql), `mbstring`, `xml`, `curl`, `zip`, `intl`.
2. Clone repo; run `composer install --no-dev --optimize-autoloader` on the build machine or server.
3. Point the vhost **document root** at `{repo}/web`.
4. Create database; copy `web/sites/default/default.settings.php` → `settings.php` (created by scaffold), add `settings.local.php` with `$databases`.
5. Run install (Drush): `vendor/bin/drush site:install standard --yes` or import existing DB + `config/sync`.
6. Enable JSON:API: `drush en jsonapi -y`.
7. TLS certificate on public hostname (required for WeChat later).
8. File permissions: `sites/default/files` writable by web user.

Optional: export config after tuning permissions: `drush config:export` → commit under `config/sync/`.

## Docker Compose (without DDEV)

A minimal stack is not bundled in MVP; **DDEV is the supported local path**. You may add your own `docker-compose.yml` using the official Drupal Docker images and the same `composer install` + `bootstrap-site.sh` flow.

## Project docs

Architecture and decisions live in the Mini Program Trial project Context (`docs/project-context.md` in the Cursor project store).

## License

GPL-2.0-or-later (Drupal core). See `LICENSE.txt`.