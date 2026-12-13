# AGENTS.md

- Wrapper only: `daemon.mjs` (imports browser-connector's `LocalBrowser`), `launch.sh`, `stop.sh`, `browse`.
- NEVER commit `profile/`, cookies, sessions, `daemon.log`, `daemon.pid`, downloads, or `.env`. Do not weaken `.gitignore`.
- CDP stays on 127.0.0.1. Do not add site-specific/business automation here; keep that in a private layer.
- Verify with `node --check daemon.mjs && bash -n launch.sh stop.sh browse`. Launching the browser is a deliberate human/agent action, not a test step.
