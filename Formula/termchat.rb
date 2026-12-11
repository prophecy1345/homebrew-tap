class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.1/termchat-v0.71.1-aarch64-apple-darwin.tar.gz"
      sha256 "4eec2d88cacd0639082df112d7a8e2df399d53245b7463e5d34c14a00bdd08ee"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.1/termchat-v0.71.1-x86_64-apple-darwin.tar.gz"
      sha256 "9a2068516111b67ef3cda30e34a4e965604b551fd41b78b4840500be8e46b82b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.1/termchat-v0.71.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ee822af60049c21aa1dce6fa027593b383f7bafc80f01e2261bf10e7ea5ad472"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.1/termchat-v0.71.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e653e2bc2236ffb0afb52d675a9f7e4a058620ae79454be57fa4e4be4bd3350"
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
