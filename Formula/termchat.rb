class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.54.0/termchat-v0.54.0-aarch64-apple-darwin.tar.gz"
      sha256 "4abf42f17627a31ad760a6d263093c98e5e23df04ded28b75444e4f71528d5d6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.54.0/termchat-v0.54.0-x86_64-apple-darwin.tar.gz"
      sha256 "3054e0bb364c7900e7bc18931c1bdcb47576df397a6e2c905f119424536d8ee9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.54.0/termchat-v0.54.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd1e093abfc41f36da6d99f67a05559e49e6bed3720e14366aeaf0f5e4661fa8"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.54.0/termchat-v0.54.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41f60895adc538f3ffb039f12f00cb1ec30676eb55b2a13b020b707197830263"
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
