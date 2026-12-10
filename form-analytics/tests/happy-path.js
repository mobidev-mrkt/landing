#!/usr/bin/env node
/*
 * Happy-path check for every lead form on mobidev.biz.
 *
 *   npm install playwright && npx playwright install chromium
 *   node happy-path.js                # all pages, desktop + mobile
 *   node happy-path.js --only=contact # pages whose key contains "contact"
 *
 * Nothing reaches HubSpot: the submit request is intercepted and answered
 * with a fake 200, so no test leads land in the CRM.
 *
 * Exit code 0 = all paths pass, 1 = something broke (use it in CI / cron).
 * A JSON report is written to ./happy-path-report.json.
 */
const { chromium, devices } = require('playwright');
const fs = require('fs');
const path = require('path');

const SITE = process.env.SITE || 'https://mobidev.biz';

// What a visitor should be able to do. "fields" is the baseline: if HubSpot
// form fields change (someone made a field required, renamed it, removed it)
// the test fails so the change is noticed and checked on purpose.
const PATHS = [
  {
    key: 'contact-us', url: '/contact-us', form: '438b123e-a5ad-4c74-a2b8-12188857179e',
    required: ['firstname', 'email', 'message', 'how_did_you_hear_about_us', 'legal_consent'],
    after: 'redirect:/thank-you'
  },
  {
    key: 'home-contact-bottom', url: '/', form: 'e6c8e54b-f4b9-4909-b748-1108962b459f',
    required: ['firstname', 'email', 'jobtitle', 'message', 'legal_consent'],
    after: 'redirect:/thank-you'
  },
  {
    key: 'blog-contact-bottom', url: '/blog/angularjs-migration-guide', form: 'e6c8e54b-f4b9-4909-b748-1108962b459f',
    required: ['firstname', 'email', 'jobtitle', 'message', 'legal_consent'],
    after: 'redirect:/thank-you'
  },
  {
    key: 'service-contact', url: '/services/ai-consulting', form: '625045a8-6496-49a0-aa1c-42ce7d17437c',
    required: ['firstname', 'email', 'message', 'legal_consent'],
    after: 'redirect:/thank-you'
  },
  {
    key: 'webinar-access', url: '/webinar/vibe-coding-vs-ai-driven-development', form: '622ef348-ff05-4202-897c-58877b2b04a7',
    required: ['firstname', 'email', 'company'],
    after: 'inline'
  }
];

const VIEWPORTS = [
  ['desktop', { viewport: { width: 1366, height: 900 } }],
  ['mobile', devices['iPhone 13']]
];

const arg = (process.argv.find(a => a.startsWith('--only=')) || '').split('=')[1];
const RENDER_TIMEOUT = 15000;

function fieldKey(name) { return /^LEGAL_CONSENT/.test(name) ? 'legal_consent' : name; }

async function runPath(browser, p, vpName, vpOpts) {
  const res = { path: p.key, viewport: vpName, url: SITE + p.url, steps: [], ok: true };
  const step = (name, ok, info) => { res.steps.push({ name, ok, info: info || '' }); if (!ok) res.ok = false; return ok; };

  const ctx = await browser.newContext(vpOpts);
  let submitted = null;
  await ctx.route(/hsforms\.com\/submissions/, async route => {
    submitted = route.request().postData() || '';
    await route.fulfill({ status: 200, contentType: 'application/json', body: '{"inlineMessage":"ok"}' });
  });
  const page = await ctx.newPage();
  const t0 = Date.now();

  try {
    // 1. Page opens
    const resp = await page.goto(SITE + p.url, { waitUntil: 'domcontentloaded', timeout: 30000 });
    if (!step('page opens', resp && resp.status() < 400, 'HTTP ' + (resp && resp.status()))) return res;

    // 2. Header CTA leads to the contact page
    const cta = await page.evaluate(() => {
      const a = [...document.querySelectorAll('a')].find(x => /contact us/i.test(x.innerText || ''));
      return a ? a.getAttribute('href') : null;
    });
    step('header "Contact us" → /contact-us', !!cta && /\/contact-us\/?$/.test(cta), String(cta));

    // 3. Form renders (forms are lazy-loaded when near the viewport)
    const sel = `form[id="hsForm_${p.form}"]`;
    let rendered = false;
    for (let i = 0; i < 30 && !rendered; i++) {
      rendered = await page.locator(sel + ' input[name="email"]').count() > 0;
      if (!rendered) { await page.mouse.wheel(0, 1200); await page.waitForTimeout(500); }
    }
    if (!step('form renders', rendered, rendered ? (Date.now() - t0) + ' ms' : 'not found in ' + RENDER_TIMEOUT + ' ms')) return res;
    const form = page.locator(sel).first();
    await form.scrollIntoViewIfNeeded();

    // 4. Required fields match the baseline
    const fields = await form.evaluate(f => [...f.querySelectorAll('.hs-form-field')].map(w => {
      const i = w.querySelector('input,textarea,select');
      if (!i || i.type === 'hidden') return null;
      const visible = !!(w.offsetWidth || w.offsetHeight);
      return { name: i.name, type: i.type || i.tagName.toLowerCase(), required: !!w.querySelector('.hs-form-required') || i.required, visible };
    }).filter(Boolean));
    const req = fields.filter(f => f.required && f.visible).map(f => fieldKey(f.name)).sort();
    const want = [...p.required].sort();
    step('required fields = baseline', JSON.stringify(req) === JSON.stringify(want),
      'now: ' + req.join(', ') + (JSON.stringify(req) === JSON.stringify(want) ? '' : ' | baseline: ' + want.join(', ')));
    res.fields = fields;

    // 5. Empty submit is blocked with a visible message
    await form.locator('[type=submit]').click();
    await page.waitForTimeout(1200);
    const errs = await form.locator('.hs-error-msgs').count();
    step('empty submit shows errors', errs > 0 && submitted === null, errs + ' error blocks');

    // 6. Fill like a real visitor and submit
    for (const f of fields.filter(x => x.visible)) {
      const loc = form.locator(`[name="${f.name}"]`).first();
      if (f.type === 'file') continue;
      if (f.type === 'checkbox') {
        if (f.required) await loc.evaluate(el => { if (!el.checked) el.click(); });
        continue;
      }
      if (f.type === 'select-one') {
        await loc.evaluate(el => {
          const o = [...el.options].find(x => x.value && !x.disabled);
          if (o) { el.value = o.value; el.dispatchEvent(new Event('change', { bubbles: true })); }
        });
        continue;
      }
      if (!f.required) continue; // happy path = minimum effort: only required fields
      const value = f.type === 'email' || f.name === 'email' ? 'qa-happy-path@example.com'
        : f.type === 'textarea' ? 'Automated happy-path check. Please ignore.' : 'QA Happy Path';
      await loc.click();
      await loc.fill(value);
    }
    await form.locator('[type=submit]').click();
    for (let i = 0; i < 20 && submitted === null; i++) await page.waitForTimeout(250);

    const leftErrors = await form.locator('.hs-error-msgs').allInnerTexts().catch(() => []);
    step('valid submit reaches HubSpot', submitted !== null,
      submitted !== null ? 'request sent (intercepted)' : 'blocked: ' + leftErrors.join(' | '));

    // 7. What the visitor sees next
    if (p.after.startsWith('redirect:')) {
      const target = p.after.split(':')[1];
      const r = await page.request.get(SITE + target);
      step('thank-you page opens', r.status() < 400, target + ' HTTP ' + r.status());
    }
  } catch (e) {
    step('no crash', false, e.message.split('\n')[0]);
  } finally {
    res.ms = Date.now() - t0;
    await ctx.close();
  }
  return res;
}

(async () => {
  const browser = await chromium.launch();
  const results = [];
  for (const p of PATHS.filter(x => !arg || x.key.includes(arg))) {
    for (const [vpName, vpOpts] of VIEWPORTS) {
      const r = await runPath(browser, p, vpName, vpOpts);
      results.push(r);
      const bad = r.steps.filter(s => !s.ok);
      console.log(`${r.ok ? 'PASS' : 'FAIL'}  ${p.key.padEnd(22)} ${vpName.padEnd(8)} ${bad.map(s => s.name + ' (' + s.info + ')').join('; ')}`);
    }
  }
  await browser.close();
  const out = path.join(process.cwd(), 'happy-path-report.json');
  fs.writeFileSync(out, JSON.stringify({ site: SITE, at: new Date().toISOString(), results }, null, 2));
  const failed = results.filter(r => !r.ok).length;
  console.log(`\n${results.length - failed}/${results.length} paths pass. Report: ${out}`);
  process.exit(failed ? 1 : 0);
})();
