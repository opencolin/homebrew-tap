# opencolin/homebrew-tap

Homebrew tap for [Moltypass](https://moltypass.app) — the local vault for AI provider keys.

## Install

```sh
brew install opencolin/tap/moltypass
```

That installs:
- `moltypass` — the CLI (v2.5.0-alpha ships the argv surface + tool-aware exec runner + streaming redactor; the Native Messaging daemon-client lands in v2.5.0)
- `moltypass-mcp` — the Model Context Protocol server (12 tools, zero-knowledge; add `{ "mcpServers": { "moltypass": { "command": "moltypass-mcp" } } }` to your MCP client config)

## Verify

```sh
moltypass version           # prints moltypass 2.5.0-alpha
moltypass help
moltypass diagnose          # shows MCP client config paths
```

## Source

The formula tracks releases of [opencolin/moltypass](https://github.com/opencolin/moltypass). Each new tag bumps `url`, `sha256`, and `version` in `Formula/moltypass.rb`.

## License

The tap itself is MIT (this README + the formula). Moltypass is MIT.
