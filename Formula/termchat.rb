class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.1/termchat-v0.52.1-aarch64-apple-darwin.tar.gz"
      sha256 "17e723166ecd193de0a34c5f5e5f13db4a3d99dd0a314dee0b140b85ff5f07c8"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.1/termchat-v0.52.1-x86_64-apple-darwin.tar.gz"
      sha256 "b63a155ce9d39776c314c2b81578c58275eaa91de5de9f23d90b23bc95671743"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.1/termchat-v0.52.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "00d52c8e7297fd242e704492c2a2d66907fea123cda6f940177e10571ab60322"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.1/termchat-v0.52.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f33fb4ad10bdeaa7411a172b12db7801740505c723dda21e21a4eb251c851fc9"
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
