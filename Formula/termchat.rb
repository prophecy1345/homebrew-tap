class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.0/termchat-v0.42.0-aarch64-apple-darwin.tar.gz"
      sha256 "adfb390a4f725cce7b330fddd04180bf3305be728275ffbaeac8150396eac1ff"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.0/termchat-v0.42.0-x86_64-apple-darwin.tar.gz"
      sha256 "45f73f97f61c3c2db329c46f34e278fa424208b5638b0f263c9cc9898f558703"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.0/termchat-v0.42.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "542af9e1816bd280cdd7a4c842758a858901d96d80c008de4074f96b60ec9e2b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.0/termchat-v0.42.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "23277a45dcd8f8b20fdc73c9ce089d99c6478117a2c1d586b2b225129f3f32c1"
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
