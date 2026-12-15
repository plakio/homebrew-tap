class PlakCli < Formula
  desc "Interactive Bash CLI for SSH servers, local domains, and SSH keys"
  homepage "https://github.com/plakio/plak-cli"
  url "https://github.com/plakio/plak-cli/archive/refs/tags/v0.4.107.tar.gz"
  sha256 "47d63abb04b08d6e80f4dc3fb57ebca0ae27ff6407d755178ba4275c3901f663"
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
    assert_match "plak v0.4.107", shell_output("#{bin}/plak version")
  end
end
