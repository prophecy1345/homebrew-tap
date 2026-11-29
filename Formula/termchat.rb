class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.1/termchat-v0.40.1-aarch64-apple-darwin.tar.gz"
      sha256 "09ee92dcf409ba97617cd4ab3ed75ac6ebbd2ea23da0862ca6323c03711313d0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.1/termchat-v0.40.1-x86_64-apple-darwin.tar.gz"
      sha256 "93a6b0c43b834086b0c69a1ef96f2977913497107b9db5a4b0d34b3b1049106a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.1/termchat-v0.40.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ab32f8892ac5d92c72a35fff576f7f1c28c4d121bc2e3715efc598b07d3574fe"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.1/termchat-v0.40.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3389d00e533558581e670c044c9ec790b5c2f16b36c2b6f8b87f438e52a34523"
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
