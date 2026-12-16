// eXim support site — progressive enhancement only; the page works without JS.
(() => {
  document.documentElement.classList.remove('no-js');

  const $ = (s, r = document) => r.querySelector(s);
  const $$ = (s, r = document) => [...r.querySelectorAll(s)];

  // Toast
  const toast = $('.toast');
  let toastTimer;
  const showToast = (msg) => {
    if (!toast) return;
    toast.textContent = msg;
    toast.classList.add('show');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => toast.classList.remove('show'), 2200);
  };

  // Mobile menu
  const menuBtn = $('.menu-btn');
  const links = $('#nav-links');
  if (menuBtn && links) {
    menuBtn.addEventListener('click', () => {
      const open = links.classList.toggle('open');
      menuBtn.setAttribute('aria-expanded', String(open));
    });
    $$('a', links).forEach((a) =>
      a.addEventListener('click', () => {
        links.classList.remove('open');
        menuBtn.setAttribute('aria-expanded', 'false');
      }),
    );
  }

  // Active nav item while scrolling
  const navMap = new Map($$('.nav-links a[href^="#"]').map((a) => [a.getAttribute('href').slice(1), a]));
  if ('IntersectionObserver' in window && navMap.size) {
    const spy = new IntersectionObserver(
      (entries) => {
        entries.forEach((e) => {
          if (!e.isIntersecting) return;
          navMap.forEach((a) => a.removeAttribute('aria-current'));
          navMap.get(e.target.id)?.setAttribute('aria-current', 'true');
        });
      },
      { rootMargin: '-45% 0px -50% 0px' },
    );
    navMap.forEach((_, id) => {
      const el = document.getElementById(id);
      if (el) spy.observe(el);
    });
  }

  // Reveal on scroll
  const reveals = $$('.reveal');
  if ('IntersectionObserver' in window) {
    const io = new IntersectionObserver(
      (entries) =>
        entries.forEach((e) => {
          if (e.isIntersecting) {
            e.target.classList.add('in');
            io.unobserve(e.target);
          }
        }),
      { rootMargin: '0px 0px -8% 0px' },
    );
    reveals.forEach((el) => io.observe(el));
  } else {
    reveals.forEach((el) => el.classList.add('in'));
  }

  // Tabs (WAI-ARIA pattern)
  const tabs = $$('[role="tab"]');
  const selectTab = (tab, focus) => {
    tabs.forEach((t) => {
      const on = t === tab;
      t.setAttribute('aria-selected', String(on));
      t.tabIndex = on ? 0 : -1;
      const panel = document.getElementById(t.getAttribute('aria-controls'));
      if (panel) panel.hidden = !on;
    });
    if (focus) tab.focus();
  };
  tabs.forEach((tab, i) => {
    tab.addEventListener('click', () => selectTab(tab));
    tab.addEventListener('keydown', (e) => {
      const d = e.key === 'ArrowRight' ? 1 : e.key === 'ArrowLeft' ? -1 : 0;
      if (!d) return;
      e.preventDefault();
      selectTab(tabs[(i + d + tabs.length) % tabs.length], true);
    });
  });

  // Copy buttons
  $$('[data-copy]').forEach((btn) =>
    btn.addEventListener('click', async () => {
      const text = $(btn.dataset.copy)?.textContent.trim();
      if (!text) return;
      try {
        await navigator.clipboard.writeText(text);
        showToast('Disalin ke clipboard');
      } catch {
        showToast('Gagal menyalin — salin manual');
      }
    }),
  );

  // Troubleshooting search
  $$('[data-filter]').forEach((input) => {
    const list = $(input.dataset.filter);
    const empty = $(`[data-empty-for="${input.dataset.filter}"]`);
    if (!list) return;
    const items = $$('details', list);
    input.addEventListener('input', () => {
      const q = input.value.trim().toLowerCase();
      let shown = 0;
      items.forEach((d) => {
        const hit = !q || d.textContent.toLowerCase().includes(q);
        d.hidden = !hit;
        if (hit) shown++;
        if (q && hit && shown === 1) d.open = true;
      });
      if (empty) empty.style.display = shown ? 'none' : 'block';
    });
  });

  // Deep links from the app (e.g. /#access-denied) open that answer.
  const openFromHash = () => {
    const id = decodeURIComponent(location.hash.slice(1));
    if (!id) return;
    const el = document.getElementById(id);
    if (el && el.tagName === 'DETAILS') {
      el.open = true;
      el.scrollIntoView({ block: 'start' });
    }
  };
  window.addEventListener('hashchange', openFromHash);
  openFromHash();

  // Year
  $$('[data-year]').forEach((el) => (el.textContent = String(new Date().getFullYear())));

  // Release info
  const fmtSize = (b) => (b >= 1048576 ? `${(b / 1048576).toFixed(1)} MB` : `${Math.round(b / 1024)} KB`);
  const fmtDate = (iso) => {
    try {
      return new Date(iso).toLocaleDateString('id-ID', { day: 'numeric', month: 'long', year: 'numeric' });
    } catch {
      return '';
    }
  };
  const relVersion = $('#rel-version');
  if (relVersion) {
    fetch('/api/release', { headers: { Accept: 'application/json' } })
      .then((r) => (r.ok ? r.json() : Promise.reject(r.status)))
      .then((rel) => {
        const v = (rel.version || '').replace('+', ' build ');
        relVersion.textContent = v ? `v${v}` : 'lihat GitHub';
        const heroV = $('#hero-version');
        if (heroV && v) heroV.textContent = `Versi ${v} tersedia`;
        if (rel.published) $('#rel-date').textContent = `· ${fmtDate(rel.published)}`;
        $$('.apk[data-abi]').forEach((a) => {
          const asset = rel.assets?.[a.dataset.abi];
          const size = $('[data-size]', a);
          if (asset?.size > 0 && size) size.textContent = fmtSize(asset.size);
        });
      })
      .catch(() => {
        relVersion.textContent = 'lihat GitHub';
      });
  }

  // Recommend the right APK when the browser can tell us the CPU.
  const reco = (abi) =>
    $$('.apk[data-abi]').forEach((a) => {
      const on = a.dataset.abi === abi;
      a.classList.toggle('recommended', on);
      const badge = $('[data-reco]', a);
      if (badge) badge.hidden = !on;
      if (on && !badge) {
        const b = document.createElement('span');
        b.className = 'apk-badge';
        b.dataset.reco = '';
        b.textContent = 'Cocok untuk perangkat ini';
        $('.abi', a)?.after(b);
      }
    });
  reco('arm64-v8a');
  const uad = navigator.userAgentData;
  if (uad?.getHighEntropyValues && /Android/i.test(navigator.userAgent)) {
    uad
      .getHighEntropyValues(['architecture', 'bitness'])
      .then(({ architecture, bitness }) => {
        if (architecture === 'arm' && bitness === '32') reco('armeabi-v7a');
        else if (architecture && architecture !== 'arm') reco('universal');
      })
      .catch(() => {});
  }
})();
