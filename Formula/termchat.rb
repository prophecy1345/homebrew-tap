class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.1/termchat-v0.58.1-aarch64-apple-darwin.tar.gz"
      sha256 "178e4131f2f566eb5d559b2828bc74585a00b5483e129847beaf7c6f87850d0d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.1/termchat-v0.58.1-x86_64-apple-darwin.tar.gz"
      sha256 "85ef3c134a9b071bc12968e7e269301344fd9bf1cec1ad3e04be5dfb09653bff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.1/termchat-v0.58.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8e8174d547ed9deb99e44c2c967b849dc6b0eac81aa3882e1ad3f02b94e39df3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.1/termchat-v0.58.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "09d5d8e383cc6d050ebcd81836ff42b335c3baf16066b042a59b363243ca6536"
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
