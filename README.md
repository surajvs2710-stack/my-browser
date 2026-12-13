# my-browser

By Suraj Singh ([@surajvs2710-stack](https://github.com/surajvs2710-stack)).

A tiny wrapper that keeps **one dedicated, persistent Chromium** alive for
agent use — separate from your everyday browser — driven through the
companion [browser-connector](https://github.com/surajvs2710-stack/browser-connector)
MCP/CDP tools. CDP binds `127.0.0.1:9333` only.

> **The `profile/` directory holds cookies and session state. It is
> git-ignored and must never be committed, shared, or published.** Same for
> `daemon.log` / `daemon.pid`. This repo ships only the wrapper scripts.

## Setup
```bash
git clone https://github.com/surajvs2710-stack/browser-connector
# clone this repo next to it (or set BROWSER_CONNECTOR_HOME=/path/to/browser-connector)
./launch.sh        # start (idempotent)
./browse browser_open '{"url":"https://example.com/"}'
./browse browser_list_tabs '{}'
./stop.sh          # stop gracefully
```
Env: `BROWSER_CONNECTOR_HOME`, `MY_BROWSER_CDP_PORT` (default 9333),
`MY_BROWSER_PROFILE` (default `./profile`), plus browser-connector's
`BROWSER_CONNECTOR_*` variables. Node.js 18+ and a local Chromium required.

Because the profile persists, logins you perform manually survive restarts —
treat the profile like a password vault: local disk only, never synced or
shared. Human-gate credential entry and irreversible actions in your agent.

Docs: [ARCHITECTURE.md](docs/ARCHITECTURE.md) · [AGENTS.md](AGENTS.md) ·
[llms.txt](llms.txt) · [CONTRIBUTING.md](CONTRIBUTING.md). MIT licence.
