class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.1/termchat-v0.94.1-aarch64-apple-darwin.tar.gz"
      sha256 "bb776fa256fdbac9306da6a83412e1e0ef41a501f7c8862dc568f54d5464a4e4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.1/termchat-v0.94.1-x86_64-apple-darwin.tar.gz"
      sha256 "66a276f93f48b6b0d38ae68ce2efa3743b6e8d76f716cdfb4bd0b7ff68f266b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.1/termchat-v0.94.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d133301c1a0a4aae8f9a49ae4f277a0a72548747a2dea9817c41ccfd13dac590"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.1/termchat-v0.94.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "293dee1677ebbabeeea032855c204ccf8feeb73f2df51ff8c860f8521c7dd7c8"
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
