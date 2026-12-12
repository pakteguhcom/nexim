# Nexim update feed

`nexim.json` is fetched by Android, Windows and Linux builds to offer updates
(`lib/services/update_service.dart`). `{}` means "no update offered".

Example after publishing v2.9.0 (build 620) — Android entries must list the
SHA-1 of **your** release signing certificate (lowercase hex, no colons):

```json
{
  "android": {
    "community": [
      {
        "version": "2.9.0",
        "build": 620,
        "url": "https://github.com/pakteguhcom/nexim/releases/tag/v2.9.0+620",
        "download_url": "https://github.com/pakteguhcom/nexim/releases/download/v2.9.0%2B620/com.pakteguh.nexim-2.9.0-620-android.apk",
        "signatures": ["<sha1-of-your-release-cert>"],
        "changelog": "…"
      }
    ]
  },
  "windows": { "open": { "version": "2.9.0", "build": 620, "url": "https://github.com/pakteguhcom/nexim/releases" } },
  "linux":   { "open": { "version": "2.9.0", "build": 620, "url": "https://github.com/pakteguhcom/nexim/releases" } }
}
```

Play Store / App Store installs update through the store; this feed is for
direct (GitHub) downloads.
