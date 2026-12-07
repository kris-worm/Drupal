# wechat_miniprogram (stub)

**Status:** Phase 2 — waiting for WeChat Mini Program **AppID** and **AppSecret**.

Planned endpoints:

- `POST /api/wechat/session` — exchange `wx.login()` code via WeChat `jscode2session`
- Optional: `GET /api/wechat/me`, phone number binding

Configure via `settings.local.php` (never commit secrets):

```php
$settings['wechat_miniprogram'] = [
  'app_id' => getenv('WECHAT_APP_ID') ?: '',
  'app_secret' => getenv('WECHAT_APP_SECRET') ?: '',
];
```

See repo root `.env.example` and `README.md`.