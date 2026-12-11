class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.2/termchat-v0.70.2-aarch64-apple-darwin.tar.gz"
      sha256 "22aa3c2a636e3e2b766959931ce5f7ed739df2e7c7f8ae04eca51752e048852e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.2/termchat-v0.70.2-x86_64-apple-darwin.tar.gz"
      sha256 "34345aa1a9faf33ed3500502c84157d22b2ba10fe41a73189db1d4525ef61a6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.2/termchat-v0.70.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3b866fede407613b6aa500bc7ea899ce00dff2f7615744618eb62008a86d42b0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.2/termchat-v0.70.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb2b275296e1a2fe3f3e4869a37223b24d25a4cecca198ea3157daecf68ae4a0"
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
