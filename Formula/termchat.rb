class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.0/termchat-v0.100.0-aarch64-apple-darwin.tar.gz"
      sha256 "5e76bde518347bc32afb9c1a78ec05ae68a5fe2a8df24535619d79b59c474e3e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.0/termchat-v0.100.0-x86_64-apple-darwin.tar.gz"
      sha256 "b084d24ba1139504350fa01e0d051966d3fb655973a094a911d7f8c653e426d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.0/termchat-v0.100.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a0f0482965e4baa33be96bc817be90687b1384cc71c452b6147a9f185c41a641"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.0/termchat-v0.100.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "66d5cf735c030e8a6f0b8a9e73e51f9bae95a69a9821a1f3139c4968b434e219"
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
