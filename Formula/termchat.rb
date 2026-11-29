class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.2/termchat-v0.42.2-aarch64-apple-darwin.tar.gz"
      sha256 "4e30734b346a4377ab913a8eb3b529c55b97329b50992a9eca8bd4005ce3a891"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.2/termchat-v0.42.2-x86_64-apple-darwin.tar.gz"
      sha256 "81e106611b69b9fe45a3bd9f35abf2ebbc85d538a13a1360877a4a70efb37b7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.2/termchat-v0.42.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "973d3a20d69231f3ff3f0cc07845376386fa7b82c249b4b6007056d4fb41d464"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.2/termchat-v0.42.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a5f2c522615f1d550e61399a48b51f2a8a08b6d441c22120fa55ffe6b1df886c"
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
