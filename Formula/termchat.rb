class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.92.0/termchat-v0.92.0-aarch64-apple-darwin.tar.gz"
      sha256 "c413755d9b7d97abc47e53a7357d2348ce5500542fe26680d0c958f2278fc9ea"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.92.0/termchat-v0.92.0-x86_64-apple-darwin.tar.gz"
      sha256 "50dc175e0027b9fd95fdc4df6cf9614cb6189ac414f6ada1ffc44d75ec684554"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.92.0/termchat-v0.92.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "40088e7784cc5dd122e50637779d3984a015df1886e4183d4ef0c6638223f775"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.92.0/termchat-v0.92.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7efab937697bf59d69e5b2e40d1540893c906e4c217b8b90cdac83d984f5cfb7"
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
