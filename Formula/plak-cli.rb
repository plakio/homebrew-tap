class PlakCli < Formula
  desc "Interactive Bash CLI for SSH servers, local domains, and SSH keys"
  homepage "https://github.com/plakio/plak-cli"
  url "https://github.com/plakio/plak-cli/archive/refs/tags/v0.4.104.tar.gz"
  sha256 "8eed675ac375173b6dd9adc75578957c98faa22adbaf9ae2ba4225780da72a5a"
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
    assert_match "plak v0.4.104", shell_output("#{bin}/plak version")
  end
end
