class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.73.0/termchat-v0.73.0-aarch64-apple-darwin.tar.gz"
      sha256 "af11d1e9c014fb5e3f41929d578612996c46fae48ed0cc1010ef805d03f2671e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.73.0/termchat-v0.73.0-x86_64-apple-darwin.tar.gz"
      sha256 "35f3abfb4626a04943a4858e2173a04d0bf0d16e371e231f85de7d40d400f9e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.73.0/termchat-v0.73.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "54a81142f0f113cff0c97cec5c2c38751cba7c1708cb86ab0766fd3a344f4ba4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.73.0/termchat-v0.73.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ec63786c82f27b65d1cecf633b81dfd883debbda2e7ede88846058abd892066"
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
