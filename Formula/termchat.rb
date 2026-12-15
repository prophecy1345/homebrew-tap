class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.86.0/termchat-v0.86.0-aarch64-apple-darwin.tar.gz"
      sha256 "dbe9f6fb87cf05fcb4f1bb7d15e9d2758d333da145adb9774368dd72441cfac7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.86.0/termchat-v0.86.0-x86_64-apple-darwin.tar.gz"
      sha256 "7904149356818dc61704e4398e07a066881b9512f8ba9bd8b5ca1a1141e28aaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.86.0/termchat-v0.86.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c8dcae5300f150e454ed5942b3eb30186d357b56bc0578e8fccfa5085f829cd3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.86.0/termchat-v0.86.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f482db4f116396c1acd98fa679ee68b1a60254db35897705bba425d8714f1edb"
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
