# Configuration sync

After `scripts/bootstrap-site.sh`, export site config here for production deploys:

```bash
ddev drush config:export -y
```

**MVP permission baseline (anonymous):**

| Permission | Notes |
|------------|--------|
| `access content` | Required for JSON:API read of **published** nodes |
| *(default JSON:API)* | `read_only: true` in core — no POST/PATCH/DELETE |

Do not grant anonymous `administer nodes`, `access user profiles`, or REST write permissions.