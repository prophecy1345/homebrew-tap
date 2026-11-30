class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.46.0/termchat-v0.46.0-aarch64-apple-darwin.tar.gz"
      sha256 "c45c6306ba181f41e65d268323c40caaaa23c2497c397d5fad8e3ca0953f676b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.46.0/termchat-v0.46.0-x86_64-apple-darwin.tar.gz"
      sha256 "b4b7e880534c725b92a87bf966a532f9f89405398abc7141a1e578d823c5648c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.46.0/termchat-v0.46.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ca3234bafd47ad56a0941a03683a428537b6778ddb6dde7e7538c4dc7f34e799"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.46.0/termchat-v0.46.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ca9f82c7208d8ce8f3d9e9a4698263adf7728b81f46de58085459d1be7b11c69"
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
