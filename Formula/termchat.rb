class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.0/termchat-v0.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "d82a448b9c711e48f3bec0348d5ea42120bd2b819751c30c358956e4594f3126"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.0/termchat-v0.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "d98ce900f1fe9c190232d00e65b5dab812c0571a17b392c75e5a3e2c0afb0f16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.0/termchat-v0.40.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "59b7999f978496ea7e37ed1833ee31990a4441d0940a13f46dbd83b338b3c4c3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.0/termchat-v0.40.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5870fb85c1c058a384d0dab76476a5d3575edd8159e1f9b736585bd8ab6a1736"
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
