class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.2/termchat-v0.104.2-aarch64-apple-darwin.tar.gz"
      sha256 "91eabc253f3f330b2ea19786170a41422f4103214ab7eaeaf3d4c43bfc01d253"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.2/termchat-v0.104.2-x86_64-apple-darwin.tar.gz"
      sha256 "a8cfb5e5c8bc714ced3497df43be50752e7a505175c687314cbec2ce40f9ef09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.2/termchat-v0.104.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3186e279b12e3c414d26073c1a831ef01c2d97d0c431edf002ee1052a30ceca8"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.2/termchat-v0.104.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8dd366c856767409241f4fc04c8bf24bcbe13a754177a49d0a8c34803c8b7d43"
    end
  end

  def install
    # lyrebird, for Tor bridges (ADR-015): termchat looks for it next to itself.
    bin.install "termchat", "lyrebird"
  end

  test do
    assert_match "termchat #{version}", shell_output("#{bin}/termchat --version")
  end
end
