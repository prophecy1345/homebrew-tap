class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.88.0/termchat-v0.88.0-aarch64-apple-darwin.tar.gz"
      sha256 "ecd7e3b6b03c7f5902c101d297e2b8c5fbfd1ae15d96c6a25689c27911e949b2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.88.0/termchat-v0.88.0-x86_64-apple-darwin.tar.gz"
      sha256 "7520ec3ea8df713f4ab56a74be9aaa938080d121cfb6a07209416853e0e16bb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.88.0/termchat-v0.88.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8e3f1b2373332cee91b7e0f817601916e866ce8a0afaa862eecf6051294243db"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.88.0/termchat-v0.88.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67298a346e97a97c825b4f997214b1237ef02ad94bb73ed97e814f50bf31a77c"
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
