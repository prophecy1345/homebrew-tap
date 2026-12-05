class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.0/termchat-v0.58.0-aarch64-apple-darwin.tar.gz"
      sha256 "a028581e5f665bc9c9c3052782873a2dbef2b611b77bdb018857bd2cf46bf4ad"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.0/termchat-v0.58.0-x86_64-apple-darwin.tar.gz"
      sha256 "d28e63dcdc4916d0aa8174bbb2856217fb710dd6f8ac4100f1de58c0611375b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.0/termchat-v0.58.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "278afe8722d8ca5ff4f7cd162a20791094fe2b17f1b8c94a2db2c8e3aea4acf0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.0/termchat-v0.58.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "387b6c8e4083353fe326190145d489bcaa693791d43fcb213240da7bcc8325d9"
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
