class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.1/termchat-v0.100.1-aarch64-apple-darwin.tar.gz"
      sha256 "2bbe959d69cbbb566bcf37ac96707bd8e7927c05125b5983cce0b9d86752c178"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.1/termchat-v0.100.1-x86_64-apple-darwin.tar.gz"
      sha256 "5884cc28f92de753eb70049202e0080eaf1cead0bda3b181fbe5eb59c5492c99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.1/termchat-v0.100.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "56efc8d316e6b35f9269efb59f8ab7797b5c34102f014308535cd4b605863008"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.1/termchat-v0.100.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "35ee42f9fd86db935b3a49c3213f33a139b9c802453ac8f1dcf6adbfe7a9b3b3"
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
