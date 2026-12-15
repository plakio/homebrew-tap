class PlakCli < Formula
  desc "Interactive Bash CLI for SSH servers, local domains, and SSH keys"
  homepage "https://github.com/plakio/plak-cli"
  url "https://github.com/plakio/plak-cli/archive/refs/tags/v0.4.106.tar.gz"
  sha256 "d1cf9c91fd64ef2522472f887fd7f4d508ea82f373fb60ed9f1e54a5ce8851ce"
  license "MIT"

  depends_on "gum"

  # Older standalone updaters replaced the Homebrew symlink with a
  # regular file. Let Homebrew back it up and relink the keg on upgrade.
  link_overwrite "bin/plak"

  def install
    system "./compile.sh"
    bin.install "plak.sh" => "plak"
  end

  def caveats
    <<~EOS
      To install or refresh the global Plak agent skill, run:
        plak skill install

      Updating with `plak update` refreshes ~/.agents/skills/plak-cli automatically.
    EOS
  end

  test do
    assert_match "plak v0.4.106", shell_output("#{bin}/plak version")
  end
end
