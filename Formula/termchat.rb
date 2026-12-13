class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.79.0/termchat-v0.79.0-aarch64-apple-darwin.tar.gz"
      sha256 "a928e7d57272ad72386a6ae5fdfc3aafacd607e73a0b28311e23aa96f9058668"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.79.0/termchat-v0.79.0-x86_64-apple-darwin.tar.gz"
      sha256 "883d9a0785cc5ab4ec18a400e389a1be3eaceb8d47877e2163442af8628e6949"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.79.0/termchat-v0.79.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4294bf5252b9621787a3e074e75809a4232ec5b2557b1f1793a91a40c7ad3205"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.79.0/termchat-v0.79.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d7c88294b29355c91d979166173b5d55cbbf97461f15aea0f31f23c5cee7f92c"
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
