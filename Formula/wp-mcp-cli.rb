class WpMcpCli < Formula
  desc "Bash + gum CLI for the WP-MCP WordPress plugin"
  homepage "https://github.com/plakio/wp-mcp-cli"
  url "https://github.com/plakio/wp-mcp-cli/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "3c539601b5341a4d4070cbdf004e89c4b9a5a0b3554ddab3dcc757f094f0951e"
  license "AGPL-3.0-or-later"

  depends_on "gum"
  depends_on "jq"

  def install
    bin.install "wp-mcp.sh" => "wp-mcp"
  end

  test do
    assert_match "wp-mcp v0.3.2", shell_output("#{bin}/wp-mcp version")
  end
end
