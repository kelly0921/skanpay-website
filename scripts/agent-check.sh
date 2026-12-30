#!/usr/bin/env bash
# Credential-free check: build the site, serve it on localhost and request every page.
# Submits no forms and contacts no deployed service. Set AGENT_CHECK_PORT to change the port.
set -euo pipefail
cd "$(dirname "$0")/.."
export ASTRO_TELEMETRY_DISABLED=1

if [ ! -d node_modules ]; then
  echo "Dependencies are missing. Run: bash scripts/agent-setup.sh" >&2
  exit 1
fi

npm run build

node --input-type=module <<'JS'
import { readdirSync } from "node:fs";
import { preview } from "astro";

const pages = readdirSync("src/pages").filter((f) => f.endsWith(".astro"));
const routes = pages.map((f) => (f === "index.astro" ? "/" : `/${f.slice(0, -6)}/`));
const server = await preview({
  root: process.cwd(),
  logLevel: "error",
  server: { host: "127.0.0.1", port: Number(process.env.AGENT_CHECK_PORT || 4329) },
});
const base = `http://127.0.0.1:${server.port}`;
const failures = [];
const links = new Set();

try {
  for (const route of routes) {
    const res = await fetch(base + route);
    const html = await res.text();
    if (res.status !== 200 || !/<title>[^<]+<\/title>/.test(html)) {
      failures.push(`${route} returned ${res.status} or has no title`);
    }
    for (const [, url] of html.matchAll(/(?:href|src)="(\/(?!\/)[^"#?]*)/g)) links.add(url);
  }
  for (const url of links) {
    const { status } = await fetch(base + url);
    if (status !== 200) failures.push(`${url} is linked but returned ${status}`);
  }
  const missing = await fetch(`${base}/agent-check-missing-page/`);
  if (missing.status !== 404) failures.push(`an unknown page returned ${missing.status}, expected 404`);
} finally {
  await server.stop();
}

if (failures.length) {
  console.error(failures.join("\n"));
  process.exit(1);
}
console.log(`Served ${routes.length} pages and ${links.size} linked local URLs successfully.`);
process.exit(0);
JS
