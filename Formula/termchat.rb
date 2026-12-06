class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.0/termchat-v0.60.0-aarch64-apple-darwin.tar.gz"
      sha256 "5e081bc8812267d14d96c6be94f9cd58e103bda3cff7cf8d9895f6295c34b5ad"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.0/termchat-v0.60.0-x86_64-apple-darwin.tar.gz"
      sha256 "152dc39746a1643b41fbef87896d78bf767f87f3dc4b30d5f4520846926df94c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.0/termchat-v0.60.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "31779f74156b24cca119d7c9116e3b6d5dfe1933641e2c5c05118d1f0ed04fd8"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.0/termchat-v0.60.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "402c24e6fee7d18a21586d721ab29cde9d23c675c8e7e4006f2022d56996d762"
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
