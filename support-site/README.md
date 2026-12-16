# eXim support site — exim.pakteguh.com

Static support pages for the eXim Android app, served by a Cloudflare Worker
with Workers Static Assets.

```
support-site/
├── wrangler.jsonc        Worker config, custom domain exim.pakteguh.com
├── src/worker.js         /download, /download/<abi>, /api/release
├── public/               index.html, privasi.html, 404.html, assets/…
└── test/                 node --test unit tests for the Worker
```

## Routes

| Path | What it does |
| --- | --- |
| `/` | Landing + docs: features, eXim vs Nexim, downloads, guides, troubleshooting, FAQ, contact |
| `/privasi` | Privacy policy and terms of use |
| `/download` | 302 to the latest `eXim-*-arm64-v8a.apk` on GitHub Releases |
| `/download/<abi>` | `arm64-v8a`, `armeabi-v7a` or `universal` |
| `/api/release` | JSON: latest tag, date and eXim APK URLs/sizes (edge-cached 10 min) |

Release data comes from the public GitHub API. If it is rate-limited, the
Worker reads the tag from the `releases/latest` redirect and builds the asset
URLs from the release workflow's naming (`eXim-<version>-<abi>.apk`). Setting a
`GITHUB_TOKEN` secret (`npx wrangler secret put GITHUB_TOKEN`) raises the API
limit but is optional.

## Local development

```bash
cd support-site
npm install
npm run dev      # http://localhost:8787
npm test
```

## Deploy

One-time setup:

1. `pakteguh.com` must be a zone in your Cloudflare account (nameservers
   pointing to Cloudflare).
2. Create an API token: Cloudflare dashboard → My Profile → API Tokens →
   *Create Token* → template **Edit Cloudflare Workers**; include the
   `pakteguh.com` zone.
3. In GitHub → Settings → Secrets and variables → Actions, add
   `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID` (Account ID is on the
   Workers & Pages overview page).

Then push to `main` (changes under `support-site/`) or run **Actions → Support
site → Run workflow**. Wrangler creates the Worker, the DNS record and the
certificate for `exim.pakteguh.com` automatically (`custom_domain: true`).
Do not create a conflicting DNS record for `exim` beforehand.

Manual deploy from a computer: `npx wrangler login && npx wrangler deploy`.
