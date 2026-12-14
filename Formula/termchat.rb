class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.82.0/termchat-v0.82.0-aarch64-apple-darwin.tar.gz"
      sha256 "b35d4c3de81a971d2f31a8c1ec955578c703dcaf87c331cbf44759c184aef497"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.82.0/termchat-v0.82.0-x86_64-apple-darwin.tar.gz"
      sha256 "dc71868835d184af0adf3ecd0dcf7177ddd37a2de7654d14981755a09397f67a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.82.0/termchat-v0.82.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe3ac8c8d1c4568bf5210a8687f9f9141930d9761003e261b11e362eab593b2b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.82.0/termchat-v0.82.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "82abcc204ee5d4757c7cab75cfbcd719e2c422aa80b7863fd728e0a510e5bb1a"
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
