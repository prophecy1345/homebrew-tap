class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.91.0/termchat-v0.91.0-aarch64-apple-darwin.tar.gz"
      sha256 "fb8c7fa6e43479d755fb7fa0194c222ff392a8bf9a10825481c34497a71f1c16"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.91.0/termchat-v0.91.0-x86_64-apple-darwin.tar.gz"
      sha256 "55833cec43aa7736b6c3606702b35370a5c8a41354dcb86b67509286bdb7133e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.91.0/termchat-v0.91.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e289c09ef90fac12c081480dff00569f8d948738677e4d410eab526585fcbab7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.91.0/termchat-v0.91.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1beeace3ed7179f340e6e3296d3a2aecbb23914fdf068546fc5c64ecd04a4b9c"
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
