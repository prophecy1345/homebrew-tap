class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.0/termchat-v0.59.0-aarch64-apple-darwin.tar.gz"
      sha256 "4061e09b79e00156256ce0a8eb659e5a0279cbecb5629497ea2639f81a804c6e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.0/termchat-v0.59.0-x86_64-apple-darwin.tar.gz"
      sha256 "152da53ed600c0c9ed03649a2e2c2b0498364554c3a4736fde2dd6479bbe124b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.0/termchat-v0.59.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3fb16d14369691663fabbca2f79874aff836ad24a27a01dab9b73e6e28f6f50e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.0/termchat-v0.59.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dc6ca340771f4d652ebc0b66de7cae345f17036aa7b19a1fbcf8432165a8a2a0"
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
