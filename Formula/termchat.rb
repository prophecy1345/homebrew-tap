class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.0/termchat-v0.94.0-aarch64-apple-darwin.tar.gz"
      sha256 "2e7b156237eb21f6c30c242320d46001970a7e2492ae3e84459a0ccbf787697c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.0/termchat-v0.94.0-x86_64-apple-darwin.tar.gz"
      sha256 "90612ee51674da144af62288f678e932ad859fb712f8350b1301d2d835db84b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.0/termchat-v0.94.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b74c99c7766f68904825c77aabd1fa2bf509fa6b8bb585232d63195248db19b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.0/termchat-v0.94.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "daed2c3adac52eb273401dff217f491d677e1d406b795f350518742b47edc802"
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
