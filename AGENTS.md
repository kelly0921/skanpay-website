# SkanPay website

Public Astro marketing site for skanpay.us. Static output, npm, no backend. This
repository is public.

## Commands

- Setup: `bash scripts/agent-setup.sh` (frozen `npm ci`, no credentials)
- Check: `bash scripts/agent-check.sh` (build, then serve and request every page)
- Develop: `npm run dev`

There is no test, lint or type-check script. A passing check does not cover visual
appearance, so look at changed pages in a browser at desktop and mobile widths.

## Where things are

- `src/pages/` one file per route; `src/layouts/BaseLayout.astro` is the shared shell
- `src/content/site.ts` shared copy, navigation and contact links
- `src/styles/global.css` all styling
- `docs/skanpay-public-content-notes.md` rules for public claims; read before editing copy
- `docs/ai/workspace.md` branch map, verified results, hosting notes and how to continue

## Rules

- Never commit private business, patent, applicant, contact or financial material.
- Merging to `main` publishes the site, and pushing any branch can publish a preview.
  Do not merge or deploy without Kelly's approval.
- Do not add `.nvmrc` or `.node-version`: Cloudflare Pages reads them and would change
  its build runtime.
- Do not submit the contact form or send email while testing.
- Keep `backup/*` branches as they are. One writer per branch.
