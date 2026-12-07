class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.0/termchat-v0.62.0-aarch64-apple-darwin.tar.gz"
      sha256 "0d964fc774c64ee06d2a1f487478a4c6cb9dd0cf14935dac425a491b26ea264a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.0/termchat-v0.62.0-x86_64-apple-darwin.tar.gz"
      sha256 "71e28f2d4c0beba0f8266ee7b22d86b426b0e23b330c691ce8ab1744d35a976e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.0/termchat-v0.62.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5d934b98c4a8a4917a37c5a9972578d940a10035b2da23a6165760dfbcfcfad8"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.0/termchat-v0.62.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "31bb997d3008460f579c6f59f3c76448348f36cac9ffebbf7e566f73f3ddf729"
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
