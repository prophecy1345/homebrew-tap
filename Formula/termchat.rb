class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.1/termchat-v0.102.1-aarch64-apple-darwin.tar.gz"
      sha256 "079672ca32446aaf1b1b8b7edf0860c0f110d868672348c6310a088f96913964"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.1/termchat-v0.102.1-x86_64-apple-darwin.tar.gz"
      sha256 "55c5c171308ed91eebec81a3d66cc0f9e7282cb7a03abfdba3f2c622c798393e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.1/termchat-v0.102.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "da853d6deefbcec862d674f64edbaf81e6e84f8905c186d323b9f1de9c1e2673"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.1/termchat-v0.102.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92538d3ba3a4a201bc6d6f7efdbcd65aac93fda4a8f2409427ff3e2c4604a830"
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
