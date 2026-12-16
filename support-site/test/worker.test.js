import { test } from 'node:test';
import assert from 'node:assert/strict';
import { summariseRelease, summaryFromTag } from '../src/worker.js';

test('summariseRelease keeps only eXim APKs, keyed by ABI', () => {
  const s = summariseRelease({
    tag_name: 'v1.0.0+1',
    published_at: '2026-12-15T00:00:00Z',
    html_url: 'https://github.com/x/y/releases/tag/v1.0.0+1',
    assets: [
      { name: 'com.pakteguh.nexim-1.0.0-1-arm64-v8a.apk', size: 1, browser_download_url: 'n' },
      { name: 'eXim-1.0.0-1-arm64-v8a.apk', size: 29, browser_download_url: 'a', digest: 'sha256:abc' },
      { name: 'eXim-1.0.0-1-armeabi-v7a.apk', size: 28, browser_download_url: 'b' },
      { name: 'eXim-1.0.0-1-universal.apk', size: 61, browser_download_url: 'c' },
    ],
  });
  assert.equal(s.version, '1.0.0+1');
  assert.deepEqual(Object.keys(s.assets).sort(), ['arm64-v8a', 'armeabi-v7a', 'universal']);
  assert.equal(s.assets['arm64-v8a'].url, 'a');
  assert.equal(s.assets['arm64-v8a'].sha256, 'abc');
  assert.equal(s.assets['armeabi-v7a'].sha256, null);
});

test('summaryFromTag follows the release workflow asset names', () => {
  const s = summaryFromTag('pakteguhcom/nexim', 'v1.0.0+1');
  assert.equal(s.version, '1.0.0+1');
  assert.equal(
    s.assets['arm64-v8a'].url,
    'https://github.com/pakteguhcom/nexim/releases/download/v1.0.0%2B1/eXim-1.0.0-1-arm64-v8a.apk',
  );
});
