class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.1/termchat-v0.95.1-aarch64-apple-darwin.tar.gz"
      sha256 "3c8e03243dd957f24f663f0b74774f7084c4ae62e3c59f1519d35c74c2bd4757"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.1/termchat-v0.95.1-x86_64-apple-darwin.tar.gz"
      sha256 "c421ab1c6887f5a6405cd09156c3d9672ce0380e56705920a03e325997e6dd97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.1/termchat-v0.95.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8fd17f3479b86da1142a0332807c24cde434f76952e0f14c1d1bad1b62544445"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.1/termchat-v0.95.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "33331be0ab92a64064c92e492b1ab03812d9e9d71b639b050fbf98a8967f8702"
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
