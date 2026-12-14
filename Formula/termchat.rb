class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.1/termchat-v0.83.1-aarch64-apple-darwin.tar.gz"
      sha256 "25b66a19bfcbb96e4505ce6983eaf86a24144d23cc6d6aeb499537481147bcc7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.1/termchat-v0.83.1-x86_64-apple-darwin.tar.gz"
      sha256 "f573b88824bc7b7a9c3f148263bffde75c62912f81f81a139a5031b3881a26c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.1/termchat-v0.83.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ffbd0d75b397d8497772e0305ad6a39c06fbd75c4ee4974f02c35b813cb3f813"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.1/termchat-v0.83.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4106dff7b20773c271897b4331370a6c3a285b57a5b252c5266baf29c74d53fc"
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
