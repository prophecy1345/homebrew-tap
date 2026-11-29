class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.1/termchat-v0.42.1-aarch64-apple-darwin.tar.gz"
      sha256 "a2fdc62f544ce5bce1170ce0d1094e23a1d626a9a55e19ae82c971b88f1355d9"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.1/termchat-v0.42.1-x86_64-apple-darwin.tar.gz"
      sha256 "367ce91fe3309d18116d54da0b1037cc66d87f682e422f56032f39c739f3fbe7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.1/termchat-v0.42.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3fd0960e4485268063b86f776f415a647c2cefc1933e4ecb7a691de27aa1af6b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.1/termchat-v0.42.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af40a0d264bede270007277c3e5444e635a685b0cc3e0d2190d7dbb3cceb8496"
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
