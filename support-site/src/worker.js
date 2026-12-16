// eXim support site Worker.
//
// Static pages live in ./public and are served by Workers Static Assets.
// This Worker only handles:
//   /download            -> latest eXim APK for arm64-v8a (most phones)
//   /download/<abi>      -> arm64-v8a | armeabi-v7a | universal
//   /api/release         -> JSON summary of the latest release
// Release data comes from the public GitHub API and is cached at the edge.

const ABIS = ['arm64-v8a', 'armeabi-v7a', 'universal'];
const CACHE_SECONDS = 600;

const SECURITY_HEADERS = {
  'Strict-Transport-Security': 'max-age=63072000; includeSubDomains; preload',
  'X-Content-Type-Options': 'nosniff',
  'Referrer-Policy': 'strict-origin-when-cross-origin',
  'X-Frame-Options': 'DENY',
  'Permissions-Policy': 'camera=(), microphone=(), geolocation=()',
};

function withHeaders(response, extra = {}) {
  const res = new Response(response.body, response);
  for (const [k, v] of Object.entries({ ...SECURITY_HEADERS, ...extra })) {
    res.headers.set(k, v);
  }
  return res;
}

function json(data, status = 200, extra = {}) {
  return withHeaders(
    new Response(JSON.stringify(data, null, 2), {
      status,
      headers: { 'Content-Type': 'application/json; charset=utf-8' },
    }),
    extra,
  );
}

/** Picks the eXim APKs out of a GitHub release. */
export function summariseRelease(release, prefix = 'eXim-') {
  const assets = {};
  for (const asset of release.assets ?? []) {
    if (!asset.name?.startsWith(prefix) || !asset.name.endsWith('.apk')) continue;
    const abi = ABIS.find((a) => asset.name.endsWith(`-${a}.apk`));
    if (!abi) continue;
    assets[abi] = {
      name: asset.name,
      size: asset.size,
      url: asset.browser_download_url,
      sha256: asset.digest?.startsWith('sha256:') ? asset.digest.slice(7) : null,
    };
  }
  const tag = release.tag_name ?? '';
  return {
    tag,
    version: tag.replace(/^v/, ''),
    published: release.published_at ?? null,
    page: release.html_url ?? null,
    assets,
  };
}

/** Builds asset URLs from a tag such as `v1.0.0+1` (workflow naming). */
export function summaryFromTag(repo, tag, prefix = 'eXim-') {
  const version = tag.replace(/^v/, '');
  const clean = version.replace(/\+/g, '-');
  const base = `https://github.com/${repo}/releases/download/${encodeURIComponent(tag)}`;
  const assets = {};
  for (const abi of ABIS) {
    const name = `${prefix}${clean}-${abi}.apk`;
    assets[abi] = { name, size: null, url: `${base}/${name}`, sha256: null };
  }
  return {
    tag,
    version,
    published: null,
    page: `https://github.com/${repo}/releases/tag/${encodeURIComponent(tag)}`,
    assets,
  };
}

async function releaseFromRedirect(repo, prefix) {
  const res = await fetch(`https://github.com/${repo}/releases/latest`, {
    redirect: 'manual',
    headers: { 'User-Agent': 'exim-support-site' },
  });
  const location = res.headers.get('Location') || '';
  const match = location.match(/\/releases\/tag\/([^/?#]+)/);
  if (!match) throw new Error(`release redirect ${res.status}`);
  return summaryFromTag(repo, decodeURIComponent(match[1]), prefix);
}

async function latestRelease(env, ctx) {
  const repo = env.GITHUB_REPO || 'pakteguhcom/nexim';
  const apiUrl = `https://api.github.com/repos/${repo}/releases/latest`;
  const cache = caches.default;
  const cacheKey = new Request(`https://cache.internal/release/${repo}`);

  const hit = await cache.match(cacheKey);
  if (hit) return hit.json();

  const headers = {
    Accept: 'application/vnd.github+json',
    'User-Agent': 'exim-support-site',
  };
  if (env.GITHUB_TOKEN) headers.Authorization = `Bearer ${env.GITHUB_TOKEN}`;
  let summary;
  const upstream = await fetch(apiUrl, { headers });
  if (upstream.ok) {
    summary = summariseRelease(await upstream.json(), env.APK_PREFIX || 'eXim-');
  } else {
    // The unauthenticated API is rate-limited per IP. The web redirect of
    // /releases/latest is not, and names the tag; asset names follow the
    // release workflow's pattern.
    console.warn(`GitHub API ${upstream.status}; using the release redirect`);
    summary = await releaseFromRedirect(repo, env.APK_PREFIX || 'eXim-');
  }

  const stored = new Response(JSON.stringify(summary), {
    headers: {
      'Content-Type': 'application/json',
      'Cache-Control': `public, max-age=${CACHE_SECONDS}`,
    },
  });
  ctx.waitUntil(cache.put(cacheKey, stored));
  return summary;
}

function releasesPage(env) {
  return `https://github.com/${env.GITHUB_REPO || 'pakteguhcom/nexim'}/releases/latest`;
}

export default {
  async fetch(request, env, ctx) {
    const url = new URL(request.url);
    const path = url.pathname.replace(/\/+$/, '') || '/';

    if (request.method !== 'GET' && request.method !== 'HEAD') {
      return json({ error: 'method not allowed' }, 405, { Allow: 'GET, HEAD' });
    }

    if (path === '/api/release') {
      try {
        const summary = await latestRelease(env, ctx);
        return json(summary, 200, {
          'Cache-Control': `public, max-age=${CACHE_SECONDS}`,
          'Access-Control-Allow-Origin': '*',
        });
      } catch (err) {
        console.error('release lookup failed:', err?.message ?? err);
        return json({ error: 'release lookup failed', fallback: releasesPage(env) }, 502);
      }
    }

    if (path === '/download' || path.startsWith('/download/')) {
      const abi = path === '/download' ? 'arm64-v8a' : path.slice('/download/'.length);
      if (!ABIS.includes(abi)) {
        return json({ error: 'unknown ABI', choose: ABIS }, 404);
      }
      try {
        const summary = await latestRelease(env, ctx);
        const asset = summary.assets[abi];
        if (asset) {
          return withHeaders(Response.redirect(asset.url, 302), {
            'Cache-Control': 'no-store',
          });
        }
      } catch (err) {
        console.error('download lookup failed:', err?.message ?? err);
        // Fall through to the release page.
      }
      return withHeaders(Response.redirect(releasesPage(env), 302), {
        'Cache-Control': 'no-store',
      });
    }

    if (path.startsWith('/api/')) return json({ error: 'not found' }, 404);

    return withHeaders(await env.ASSETS.fetch(request));
  },
};
