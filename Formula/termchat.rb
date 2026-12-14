class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.1/termchat-v0.85.1-aarch64-apple-darwin.tar.gz"
      sha256 "ffe2fef2cfc7ed7aa548d12a2a7f773b166f2ebfdbf8ff39a34590ac9b49d47e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.1/termchat-v0.85.1-x86_64-apple-darwin.tar.gz"
      sha256 "e78b1ec707f73846f93b5ff0f3da68f6c5fe050c2a9012b1bb48b34807a0edc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.1/termchat-v0.85.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5f4b4b3524582b79fbba587fd30cb4cf1f39f85fdd50c8b4d951c9beb1c638f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.1/termchat-v0.85.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "56c1f22b8cda4d379c057ead0ddc34f72cb61ee30459a774929161142dcf2d2a"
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
