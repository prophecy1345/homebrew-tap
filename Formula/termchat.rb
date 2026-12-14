class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.0/termchat-v0.81.0-aarch64-apple-darwin.tar.gz"
      sha256 "07e46bf5704da4f85a1bfc5ade9f3335b088f1afdda135c6436b89c836a8e4ca"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.0/termchat-v0.81.0-x86_64-apple-darwin.tar.gz"
      sha256 "2dd3248d7044f5747b482cd4a201eb48fe7b07b72f53cf2e923cd14ecc2d2c7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.0/termchat-v0.81.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9d244335f31d04e4aa0cc61efa02d73d3b5718742e99ec691b34f8fa4cdb5159"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.0/termchat-v0.81.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c68ab10d154acb73994ec3e520eddb2228cc7f4c788749cea7ddec2bc8b90f75"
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
