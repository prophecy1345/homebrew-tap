class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.1/termchat-v0.81.1-aarch64-apple-darwin.tar.gz"
      sha256 "1dee88e2b1bcd0d1a20a7ae7aa5e3d7967cb5361f1d5323db6cdf22bb2aee5c4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.1/termchat-v0.81.1-x86_64-apple-darwin.tar.gz"
      sha256 "1f45edb15c9870521e6f184229131b4d01883ea290b1a3930ffc76cb5f5c3b65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.1/termchat-v0.81.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dd47fa65cab17e8961d500c962a22d637ca1d88110942d2a7168c8acd8297c14"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.1/termchat-v0.81.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "73cde9c01a45dfce52da355950c8250a385e70b81a4bbb6a50a6460ee2b01080"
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
