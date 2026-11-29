class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.5/termchat-v0.40.5-aarch64-apple-darwin.tar.gz"
      sha256 "93f18fd69cb52dc9d6e88b681972012159487780efef1b000ab2da996a4f93d6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.5/termchat-v0.40.5-x86_64-apple-darwin.tar.gz"
      sha256 "ca27a4c1882e91b4b2164fd1a7946b92769f48c7e4de3a2e8cf08a20f2245e2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.5/termchat-v0.40.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4720e3f3cb859eb4c21904b59f2e79751ddf2ee527a44280414f53ab84979b54"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.5/termchat-v0.40.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "15e0b7e690eb7017543753c6802a9f33aea5f433e4eb984b898d1d107ac04b47"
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
