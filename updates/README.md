# Nexim update feed

`nexim.json` is fetched by Android, Windows and Linux builds to offer updates
(`lib/services/update_service.dart`). `{}` means "no update offered".

Example after publishing v1.0.1 (build 2) — Android entries must list the
SHA-1 of **your** release signing certificate (lowercase hex, no colons):

```json
{
  "android": {
    "community": [
      {
        "version": "1.0.1",
        "build": 2,
        "url": "https://github.com/pakteguhcom/nexim/releases/tag/v1.0.1+2",
        "download_url": "https://github.com/pakteguhcom/nexim/releases/download/v1.0.1%2B2/com.pakteguh.nexim-1.0.1-2-universal.apk",
        "signatures": ["<sha1-of-your-release-cert>"],
        "changelog": "…"
      }
    ]
  },
  "windows": { "open": { "version": "1.0.1", "build": 2, "url": "https://github.com/pakteguhcom/nexim/releases" } },
  "linux":   { "open": { "version": "1.0.1", "build": 2, "url": "https://github.com/pakteguhcom/nexim/releases" } }
}
```

Play Store / App Store installs update through the store; this feed is for
direct (GitHub) downloads.
