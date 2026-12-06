class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.3/termchat-v0.59.3-aarch64-apple-darwin.tar.gz"
      sha256 "881c89bff27dd041bc55b17e2bd43db7e63e6d10f3401e0feeade518c08a1e65"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.3/termchat-v0.59.3-x86_64-apple-darwin.tar.gz"
      sha256 "37cecbce3e10e1db8e56c90c6185e0ef745055c6d4efd35243e177d328f795cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.3/termchat-v0.59.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "99e15360278a02b2c21b79a245539f3dcd33a13eb2f5dbdacb7f44533225cdf4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.3/termchat-v0.59.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a573c4ad59d0d9d0ed4fde5f7370446ef6eac218b7e21ffa5edb4b3078419ff"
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
