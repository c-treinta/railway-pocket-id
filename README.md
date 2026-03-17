# Pocket ID

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.app/new/template?template=https://github.com/c-treinta/railway-pocket-id)

Lightweight OIDC provider with passkey support.

**Services:** `pocket-id-app`, `Postgres` (Railway-managed)

## Deploy

```bash
make deploy
```

## Post-Deploy

Set `APP_URL` to your Railway public domain:
```bash
railway variable set --service pocket-id-app APP_URL=https://your-domain.railway.app
```

## Environment Variables (auto-wired)

| Variable | Value |
|----------|-------|
| `DB_PROVIDER` | `postgres` |
| `DATABASE_CONNECTION_STRING` | Railway reference to `Postgres` |
