class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.0/termchat-v0.67.0-aarch64-apple-darwin.tar.gz"
      sha256 "16f8e37f1a6a2378b2c6f1d64038d61bb890326713bfa503a8f06b90ea8213b0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.0/termchat-v0.67.0-x86_64-apple-darwin.tar.gz"
      sha256 "29bb6ff9466bac336c6bd7cd77ba34487a53ada12f0c5813a04ba6c72fa9e180"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.0/termchat-v0.67.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a9a5e776fd4a902b17361200600232c6b603362a9a98e2d0e11c4e88079eee6a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.0/termchat-v0.67.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "70f0143c10842cc1128c7f14445312a8fb164aa93ad563dc8964a4829c16ba89"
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
