class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.0/termchat-v0.55.0-aarch64-apple-darwin.tar.gz"
      sha256 "88f527af356d1488fd73d28efbe0dda176e7e7e2d290f53d18edc15f604a1df1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.0/termchat-v0.55.0-x86_64-apple-darwin.tar.gz"
      sha256 "674d5f359b20175f4774e65639a30a140a31a586624d715fdeff44e57c6a695a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.0/termchat-v0.55.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dc2ff975a635ec8f2c202b3ea6ab7d37f23ed4fe9c076c0f6c6d555c66460d1d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.0/termchat-v0.55.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81d04f81522008d0a3ede0712dfbb3337a207ce8370897a0117979d911f6b0df"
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
