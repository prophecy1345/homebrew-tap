class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.96.0/termchat-v0.96.0-aarch64-apple-darwin.tar.gz"
      sha256 "85ac755bae0ac8613e2738f7a9db302147a3fdf0343a38a57634f4550b5efac3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.96.0/termchat-v0.96.0-x86_64-apple-darwin.tar.gz"
      sha256 "cf93f1745394e1ae045757cd23f3ee7328a0f66408359923e81017075885e115"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.96.0/termchat-v0.96.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5ea174f057199016369981f93c82cd8cee86442e9c4abd6f5878f281c17ed7a3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.96.0/termchat-v0.96.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a1620415b49144ce198b467849b69c4e9326d50e294939a4468a4818a99d13a"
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
