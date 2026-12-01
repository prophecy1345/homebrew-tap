class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.51.0/termchat-v0.51.0-aarch64-apple-darwin.tar.gz"
      sha256 "f4d16364c2555538a822e8ac160f441888ae8982601774c9dcafc48d07b25ab1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.51.0/termchat-v0.51.0-x86_64-apple-darwin.tar.gz"
      sha256 "6bab6bb098bd7908706deaf6ffcf3705a03e754137fe99411fbb0a7633a46eaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.51.0/termchat-v0.51.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "06c0e5f6faec9644d23d998463b9af340776526d5f188dc9bbd647b116ac4c75"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.51.0/termchat-v0.51.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d61acb5c4583fa4e87c220dc8a441ffa14a861d21f707a997624b58e5108753c"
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
