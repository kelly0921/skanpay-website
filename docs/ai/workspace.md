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
