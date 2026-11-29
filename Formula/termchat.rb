class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.43.0/termchat-v0.43.0-aarch64-apple-darwin.tar.gz"
      sha256 "ddcec399d638c0db5b3173223ea709d19101167c1422ece79f02cdf7809d25f6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.43.0/termchat-v0.43.0-x86_64-apple-darwin.tar.gz"
      sha256 "61a12877b1c538079c2bf1bc85e25d10fabdf46178a711fa1d876720a491be3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.43.0/termchat-v0.43.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "659556df34315a2f0e3f94ae95ad60e3bcda0b49e83059dd764c53aaf4981b04"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.43.0/termchat-v0.43.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a84a3642bdbcf4ea32182b81d52dd079d8c930e00b8c610ae1fc61741617d6ef"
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
