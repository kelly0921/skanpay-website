# Workspace notes for Claude and Codex

Detailed context behind the short [AGENTS.md](../../AGENTS.md). This repository is
public: keep business, patent, contact and credential details out of this file.

## Migration plan (2026-12-30)

Goal: let either assistant continue this site from a fresh clone, with no change to
the site, its dependencies or its hosting.

1. Record this plan, the research and the source map before any other edit.
2. Add a short `AGENTS.md`, and a `CLAUDE.md` that only imports it.
3. Add `scripts/agent-setup.sh` and `scripts/agent-check.sh`, using the existing npm
   lockfile and build script, with no credentials.
4. Run setup, build and a local serving check from a clean clone and record results.
5. Open one PR against `main` for operator review. Do not merge.

Out of scope: application, manifest, lockfile, Astro config, hosting or runtime
changes, upgrades, and reconciling backup branches.

### Research

| Source | What it decides here |
| --- | --- |
| [Claude Code best practices](https://code.claude.com/docs/en/best-practices) | Keep instructions short, give the assistant a check to run, import `AGENTS.md` from `CLAUDE.md`. |
| [AGENTS.md discussion](https://github.com/anthropics/claude-code/issues/995) | Community basis for one shared instruction file (read by the operator, not re-read in this session). |
| [npm ci](https://docs.npmjs.com/cli/v11/commands/npm-ci/) | Frozen install: fails on lockfile drift, replaces `node_modules`, never writes package files. |
| [Install Astro](https://docs.astro.build/en/install-and-setup/) | Even-numbered Node only. Current docs ask for 22.23.4+; the locked Astro 7.0.6 itself declares `>=22.12.0`. |
| [Deploy Astro](https://docs.astro.build/en/guides/deploy/) | `npm run build` writes `dist/`; preview it locally. |
| [Cloudflare Pages build image](https://developers.cloudflare.com/pages/configuration/build-image/) | Hosting picks its Node version from root files, so no root runtime pin is added. |

## Source and branch map (read 2026-12-30)

| Ref | Commit | Meaning |
| --- | --- | --- |
| `main` | `2a9cbb6b6beeb6cdbb157543ea787c735ee616ed` | Latest site source (2026-08-26), base of this migration, and the production branch. |
| `backup/ai-workspace-2026-12-29` | `2a9cbb6b6beeb6cdbb157543ea787c735ee616ed` | Preservation ref, identical to `main` when read. |
| `backup/local-2026-11-23` | `b2def895fe079742abb3a1122e66a1df93cd29c8` | One commit ahead of `main`: 11 prototype images under `tmp/`, no source changes. |

No site work is stranded on a non-default branch. The November images are reference
assets the site does not use. They stay on their branch, deliberately unreconciled.
`docs/skanpay-strategy-brief.md` is gitignored and private; it must stay out of Git.

## Hosting facts

- Cloudflare Pages is connected to this repository. Its check on `main` succeeded, and
  the commit also has a branch preview URL for a backup branch, so branch pushes
  can publish previews.
- Commits in this migration start with `[CF-Pages-Skip]`, which
  [Cloudflare documents](https://developers.cloudflare.com/pages/configuration/git-integration/github-integration/)
  as skipping the deployment. Merging without that prefix rebuilds production. The
  built output is the same, as recorded below.
- The Pages dashboard (build command, Node version, variables) was not inspected.

## Verified results

Linux cloud container, Node 22.24.0, npm 10.9.9, 2026-12-30:

| Command | Result |
| --- | --- |
| `bash scripts/agent-setup.sh` | Passed: 196 packages from the unchanged lockfile. |
| `bash scripts/agent-check.sh` | Passed: 6 pages built; 6 pages and 13 linked local URLs served. |
| Same check with a deliberately broken link (then reverted) | Failed as intended. |
| `diff -r` of `dist/` built from `main` and from this branch | Identical. |
| `npm run dev` | Home page returned 200 on localhost. |

In an assistant session, `npm run dev` leaves the server running in the background;
stop it with `npx astro dev stop`.

Not verified: Windows, visual appearance, external links and fonts, the contact form
(it opens a `mailto:` link), email delivery, and the live site.

## Continue from here

1. `git fetch origin`, then branch from current `main`. Confirm nobody else is writing
   to the branch you pick.
2. Run `bash scripts/agent-setup.sh`, then `bash scripts/agent-check.sh`.
3. For copy changes, read `docs/skanpay-public-content-notes.md` first, then edit
   `src/content/site.ts` or the page file. Preview with `npm run dev`.
4. Run the check again, look at the changed pages, and open a PR against `main`.
5. Update this file only when a branch, check or hosting fact changes.
