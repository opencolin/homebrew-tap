# Homebrew formula for the moltypass CLI.
# See https://moltypass.app and https://github.com/opencolin/moltypass.
class Moltypass < Formula
  desc "Local vault for AI provider keys — CLI + MCP server"
  homepage "https://moltypass.app"
  url "https://github.com/opencolin/moltypass/archive/refs/tags/v2.5.0-beta.tar.gz"
  sha256 "0ccf0314bd3a348dfd62e294d9eaac46cf0c100db28015555ca66553dd9348b6"
  license "MIT"
  version "2.5.0-beta"

  depends_on "node"

  def install
    # Ship the CLI as plain JS (bin/ + lib/) — no build step at install time.
    libexec.install "bin"
    libexec.install "lib"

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
      moltypass v#{version} — end-to-end vault + CLI now works.

      Get started:
          moltypass init                       # create a vault
          moltypass add anthropic personal     # store a key
          moltypass exec claude hello          # run with keys injected

      Connect an AI agent to the MCP:
          { "mcpServers": { "moltypass": { "command": "moltypass-mcp" } } }

      Full docs: https://moltypass.app
    EOS
  end

  test do
    assert_match "moltypass 2.5.0-beta", shell_output("#{bin}/moltypass version")
    assert_match "moltypass exec", shell_output("#{bin}/moltypass help exec")
  end
end
