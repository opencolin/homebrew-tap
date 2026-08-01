# Homebrew formula for the moltypass CLI.
# See https://moltypass.app and https://github.com/opencolin/moltypass.
class Moltypass < Formula
  desc "Local vault for AI provider keys — CLI + MCP server"
  homepage "https://moltypass.app"
  url "https://github.com/opencolin/moltypass/archive/refs/tags/v2.5.0-alpha.tar.gz"
  sha256 "556172dcdc3e742d76d0ee9e130eb639bceed90a0255804dcd2677f78b9a09a9"
  license "MIT"
  version "2.5.0-alpha"

  depends_on "node"

  def install
    # v2.5.0-alpha ships the CLI as Node scripts. We copy the whole source
    # into libexec (no build step required — no TypeScript compile at
    # install time yet) and expose two shim binaries.
    libexec.install Dir["*"]

    (bin/"moltypass").write <<~SHIM
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/moltypass" "$@"
    SHIM
    (bin/"moltypass-mcp").write <<~SHIM
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/moltypass-mcp" "$@"
    SHIM
    chmod 0755, bin/"moltypass"
    chmod 0755, bin/"moltypass-mcp"
  end

  def caveats
    <<~EOS
      moltypass v#{version} ships the CLI surface + MCP server.
      The Native Messaging daemon-client lands in v2.5.0 (non-alpha) —
      until then `moltypass exec` returns a structured daemon_not_running
      error (exit 74).

      To connect an AI agent to Moltypass MCP, add to its config:
          { "mcpServers": { "moltypass": { "command": "moltypass-mcp" } } }

      Full docs: https://moltypass.app
    EOS
  end

  test do
    assert_match "moltypass 2.5.0-alpha", shell_output("#{bin}/moltypass version")
    assert_match "moltypass diagnose", shell_output("#{bin}/moltypass help diagnose")
  end
end
