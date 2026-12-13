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
    # Stage the agent skill in the keg. Homebrew's post_install runs
    # sandboxed with a temporary HOME, so it cannot write the global skill
    # to ~/.agents/skills/wp-mcp/; instead the wp-mcp binary itself syncs
    # that copy from this staged file on its next run (and
    # `wp-mcp skill install global` uses it offline too). Keep the global
    # destination in sync with commands/skill in plakio/wp-mcp-cli.
    pkgshare.install "skills/wp-mcp/SKILL.md"
  end

  def caveats
    <<~EOS
      The wp-mcp agent skill will be installed to
      ~/.agents/skills/wp-mcp/SKILL.md (global) automatically on the next
      wp-mcp run, and refreshed after upgrades. Set WPMCP_NO_SKILL=1 to
      disable that. To install or refresh it right now, run:
        wp-mcp skill install global
    EOS
  end

  test do
    assert_match "wp-mcp v0.3.2", shell_output("#{bin}/wp-mcp version")
    assert_predicate pkgshare/"SKILL.md", :exist?
  end
end
