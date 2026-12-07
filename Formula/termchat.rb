class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.61.0/termchat-v0.61.0-aarch64-apple-darwin.tar.gz"
      sha256 "6d9c5b28123cbd57d535d4e16e6d582288bbd3ad35063fffd7e6c1cf0d91145b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.61.0/termchat-v0.61.0-x86_64-apple-darwin.tar.gz"
      sha256 "a3e2ea56a66d6110bcf811d0441d3a99c10e6e00986dfa910c4a68eb68b03def"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.61.0/termchat-v0.61.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9d54596267d543905fc34bc59b75ab223f7aeeb0716c138d345d9256fea9d0e1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.61.0/termchat-v0.61.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f93dfc34acf42514fd4db99d5384686be04316b3b4c8a7f580db2995c15a4338"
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
