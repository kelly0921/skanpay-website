#!/usr/bin/env bash
# Credential-free setup: check the runtime, then install exactly what the lockfile says.
set -euo pipefail
cd "$(dirname "$0")/.."
export ASTRO_TELEMETRY_DISABLED=1

node -e '
  const [major, minor] = process.versions.node.split(".").map(Number);
  if (major % 2 || major < 22 || (major === 22 && minor < 12)) {
    console.error(`Node ${process.versions.node} is unsupported. Use an even-numbered release, 22.12.0 or newer.`);
    process.exit(1);
  }
'
echo "node $(node --version), npm $(npm --version)"
npm ci --no-audit --no-fund
