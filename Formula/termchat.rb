class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.65.0/termchat-v0.65.0-aarch64-apple-darwin.tar.gz"
      sha256 "1245d134b68f8b69301952c569c1a9293f894094080fc7a3208bcfba38552e70"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.65.0/termchat-v0.65.0-x86_64-apple-darwin.tar.gz"
      sha256 "c0a039c35bdb81eaf9616959a94fa5de46606490e79fbd8ce4dc68b3205d23c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.65.0/termchat-v0.65.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b087db6919b26322c54500bd1a5e9e3cbc8d46d0ef6f440326c55deaf5954492"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.65.0/termchat-v0.65.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d67f91ee2f999f9e79d12a9722e109dd8b6ec6d82315d08b82adc0ec7d365a34"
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
