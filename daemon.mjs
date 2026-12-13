// my-browser daemon: keep ONE dedicated Chromium alive on 127.0.0.1:9333
// with its own git-ignored profile. Driven via ./browse <tool> '<json>'.
// Requires a browser-connector checkout: set BROWSER_CONNECTOR_HOME, or
// place it as a sibling directory (../browser-connector).
import { dirname, join } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';
const here = dirname(fileURLToPath(import.meta.url));
const connectorHome = process.env.BROWSER_CONNECTOR_HOME || join(here, '..', 'browser-connector');
const { LocalBrowser } = await import(pathToFileURL(join(connectorHome, 'src', 'browser.js')).href);
const env = { ...process.env, BROWSER_CONNECTOR_CDP_PORT: process.env.MY_BROWSER_CDP_PORT || '9333', BROWSER_CONNECTOR_PROFILE: process.env.MY_BROWSER_PROFILE || join(here, 'profile') };
const browser = new LocalBrowser({ env });
await browser.ensureStarted();
console.log(JSON.stringify({ ok: true, ...(await browser.status()) }));
const shutdown = async () => { try { await browser.close(); } catch {} process.exit(0); };
process.on('SIGTERM', shutdown); process.on('SIGINT', shutdown);
setInterval(() => {}, 60000);
