class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.2/termchat-v0.87.2-aarch64-apple-darwin.tar.gz"
      sha256 "cb18874fe1957ac82604feeae5bc0f0cec162543e973ca76bc3c57d97c4080b2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.2/termchat-v0.87.2-x86_64-apple-darwin.tar.gz"
      sha256 "0ba101443c4cf77e145153b03a3a1031026f906381cb7467a32480e8d2395505"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.2/termchat-v0.87.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4fb4cb3c8cfa51f6ee92a7bf502c9b1d7fdee1147fa16f9486700951abe8ca48"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.2/termchat-v0.87.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a65999d3b6ad2953ffd78eb816d8cc371543f644216d3db9d4d6ca9110d9321"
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
