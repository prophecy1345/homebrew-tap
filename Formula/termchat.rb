class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.64.0/termchat-v0.64.0-aarch64-apple-darwin.tar.gz"
      sha256 "c65c36ef5b285118e9a4467bebd4d30a63fabd1ac17f1c4594c52b44197be192"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.64.0/termchat-v0.64.0-x86_64-apple-darwin.tar.gz"
      sha256 "ccb33b7d910993d7d4adfb6418b1612a0569e0b7a89e8203fc7a6a95922359c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.64.0/termchat-v0.64.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7b766a9e2ec856391707a2d667aebf409d3bfb149c6f4b4d15a12833d32ae305"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.64.0/termchat-v0.64.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cab5a001d4b1a495343cc1a7670ac32874b04e06b5429e1080f65474864906c9"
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
