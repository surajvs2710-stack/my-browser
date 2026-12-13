# Architecture

```
./browse --> browser-connector/client/call.mjs --MCP stdio--> (attaches to CDP 127.0.0.1:9333)
./launch.sh --> daemon.mjs --> browser-connector LocalBrowser --> dedicated Chromium
                                                              profile/ (local only, git-ignored)
./stop.sh --> SIGTERM daemon --> graceful Browser.close
```

The daemon owns the browser lifetime so MCP-client disconnects do not close
it; only `stop.sh`/SIGTERM does. All page actions go through
browser-connector's tools — this repo adds no automation of its own.
