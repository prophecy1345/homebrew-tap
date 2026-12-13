class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.78.0/termchat-v0.78.0-aarch64-apple-darwin.tar.gz"
      sha256 "dfe29921c6576c3d1da93b125fd80d170f3753ec7cdd5534f0f1ba0465fa036a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.78.0/termchat-v0.78.0-x86_64-apple-darwin.tar.gz"
      sha256 "5096badb45701c291cb34b0d4c141778c1e5b893d35104c190362a709df6de9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.78.0/termchat-v0.78.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7ef8b3751cb7c41f16f06e7fe02c739b2658b6cd018d59cab91f3862c07496cd"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.78.0/termchat-v0.78.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d91a1cfc4eaf62c02e7adb9af7a78b2e568289d3bcec6cc6462af66dfd221fe2"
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
