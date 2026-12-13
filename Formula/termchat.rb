class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.1/termchat-v0.75.1-aarch64-apple-darwin.tar.gz"
      sha256 "5584f3ddfd1b8e79aa2b75523cedfb364f21b41ae13f75b892397d7a451250c1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.1/termchat-v0.75.1-x86_64-apple-darwin.tar.gz"
      sha256 "25fa91eae4ea90510acd329c209ece58527c29e71ff52ab290f033a5b1a31a94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.1/termchat-v0.75.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7fe1152b691cb74b3dbefffdc635d716426c5155064529f973bf85301fcc734f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.1/termchat-v0.75.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6c14e2eefb5d284e6bea50564377e7392f671672936d81159614ece3e30647d7"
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
