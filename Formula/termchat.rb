class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.1/termchat-v0.55.1-aarch64-apple-darwin.tar.gz"
      sha256 "ae5c4c7af837d09d19b51cca37beb29e8792e8b505d3931d53966227f131b772"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.1/termchat-v0.55.1-x86_64-apple-darwin.tar.gz"
      sha256 "cec75c2d5ccd96bfce58d5a09e7736f7f66debadd2c1f30484e3aa6e9133bdc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.1/termchat-v0.55.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eeb1060ac2a0e2b623b4c9147c13311656fb39ac7fe998dd9b6d5b5259a06148"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.1/termchat-v0.55.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "802669a45d20a8af71f66cb03f7ae584a20fc294400cda6ef4a8159b7d471e35"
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
