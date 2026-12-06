class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.4/termchat-v0.59.4-aarch64-apple-darwin.tar.gz"
      sha256 "d839771b2333df6af6e2869812eb013fefd27bdacb903eff92c17599bcb86d7f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.4/termchat-v0.59.4-x86_64-apple-darwin.tar.gz"
      sha256 "9abb08f45c4cc902235d3922f7dd1d3bf9c99d3c7c0876492bbeb122035342c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.4/termchat-v0.59.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4e1100c46c642798b26cb7d49a27a016a70d91c08e8e45a9e46d199fed970641"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.4/termchat-v0.59.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b6a5110914a3c46f8a5feb2df9522fd40ce1b45b415625cdd75df277673f8fdc"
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
