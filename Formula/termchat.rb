class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.1/termchat-v0.104.1-aarch64-apple-darwin.tar.gz"
      sha256 "ba22b27c7edc0e7c5b0245159731057e0bbe4732fc1d442827ec95c6ba8df13f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.1/termchat-v0.104.1-x86_64-apple-darwin.tar.gz"
      sha256 "2bb911d929cd7fc51d39b1b1b211a9253c2b8db42f5d68903233cda4d3f94760"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.1/termchat-v0.104.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "deae32224d53d804f2e20decc1ef2bf1fbc49e7dd8ed6b4002d3165eba7dc038"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.1/termchat-v0.104.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "233c426f323fe0069eabfab0c20719e5dc8d93683b4aded3e349ec4c7b9dc5c3"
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
