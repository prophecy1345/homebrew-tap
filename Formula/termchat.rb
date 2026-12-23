class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.93.0/termchat-v0.93.0-aarch64-apple-darwin.tar.gz"
      sha256 "af7c2f0c32a4b5e65d8ebc0c9f62b2cd790b8acf158ff182b6727d9847435419"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.93.0/termchat-v0.93.0-x86_64-apple-darwin.tar.gz"
      sha256 "7aa542b28f12ba62d3a971cacbab1270f6ceec8a0fe31af25cd0f97a5b290bb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.93.0/termchat-v0.93.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f8b8a783123173b8ae4067ac4ade3b5f6bcb9b67714e31caa7f54caf77d85337"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.93.0/termchat-v0.93.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "72bdc586e5e83edc2270d6457ef120461030e155b21b61fea416ab509b0aceb9"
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
