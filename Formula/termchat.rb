class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.0/termchat-v0.84.0-aarch64-apple-darwin.tar.gz"
      sha256 "38b38d023086046790ee12ceb4d0ba7eeee4657aa27bf9431841e021d71eda17"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.0/termchat-v0.84.0-x86_64-apple-darwin.tar.gz"
      sha256 "22184660d79c63fdbf75cc7c1747375d8bd8f77fb8d291c705c606dd27b54796"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.0/termchat-v0.84.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "815d41b652a20d07984b8f91870d40acf956eac7cd3fb5dda3004b7adaa3c6cc"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.0/termchat-v0.84.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "531901197097c83d014b5226176aa41a3816beee502dde4af2daaa2f53c9197c"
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
