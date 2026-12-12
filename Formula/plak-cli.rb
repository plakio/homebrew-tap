class PlakCli < Formula
  desc "Interactive Bash CLI for SSH servers, local domains, and SSH keys"
  homepage "https://github.com/plakio/plak-cli"
  url "https://github.com/plakio/plak-cli/archive/refs/tags/v0.4.103.tar.gz"
  sha256 "10ba56850c2349e2cc3be16474e132c975bbdcfffdcd8e37f0ad313435f01a82"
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
        plak skill install global

      Updating with `plak update` refreshes ~/.agents/skills/plak-cli automatically.
    EOS
  end

  test do
    assert_match "plak v0.4.103", shell_output("#{bin}/plak version")
  end
end
