class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.47.0/termchat-v0.47.0-aarch64-apple-darwin.tar.gz"
      sha256 "4998446bcc8322a223f072dec29d017add2ea04bbffdcc8ca3ac431862f57934"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.47.0/termchat-v0.47.0-x86_64-apple-darwin.tar.gz"
      sha256 "a04a7d7ed6654812ef9249a12630c8dad24263682c9022d0c210d98df21b7d05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.47.0/termchat-v0.47.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cbb3a24a4a49059646f3e721686094b02075e0a199b0616715de4bd451e979c7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.47.0/termchat-v0.47.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ae9c46454a2327bb6383a7a21ded2af63562c20f58de470f09cbcdc767cda656"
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
