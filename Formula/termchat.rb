class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.0/termchat-v0.85.0-aarch64-apple-darwin.tar.gz"
      sha256 "77bf6006b01b9ca1a454f4219bcee12c582e988c23dbbe03959cc4a8bc0cae1a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.0/termchat-v0.85.0-x86_64-apple-darwin.tar.gz"
      sha256 "58f94b4b59c860a6711cb49105cf8a2f179bf2ec6a02d22134f45e785d3e57f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.0/termchat-v0.85.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f0671e0533ad69dffdaf00a0cbd39826b372652c96222c0a7a7fd91471902368"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.0/termchat-v0.85.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b73785bfa048fe60e2fae7490b684a94a0e5aea241795109ef6c9408f7bebc80"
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
