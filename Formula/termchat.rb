class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.77.0/termchat-v0.77.0-aarch64-apple-darwin.tar.gz"
      sha256 "b6c1a370ba678a4168115128d6a61cceb758d987b2c22991773419050d6c3b6a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.77.0/termchat-v0.77.0-x86_64-apple-darwin.tar.gz"
      sha256 "90c07bb062bb75b2e7659feb1038ace9975b264a6b7d1592e6c5a7c971565df6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.77.0/termchat-v0.77.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8529815880c7896eca4e01d2a14cec466665e2c405af92798d6d1ee1dc5cbd48"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.77.0/termchat-v0.77.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c41f8591202699f19b16739226017e584b12fa1362c44c53ecccfe957039f6fe"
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
