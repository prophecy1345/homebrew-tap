class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.53.0/termchat-v0.53.0-aarch64-apple-darwin.tar.gz"
      sha256 "83ca6ae61bb886722e75d617ac50d63e534f54e38748c62fa943038a02d34d6f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.53.0/termchat-v0.53.0-x86_64-apple-darwin.tar.gz"
      sha256 "c8fc9937425c05eadfc98ff231bc454164668d3d4c0aba514eb324da541ed8ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.53.0/termchat-v0.53.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3918a842e9543e91403f5f2230963821ac08c9fea9dd1b011e873a6680474208"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.53.0/termchat-v0.53.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d11b6cb388babafa6bc339ba554c1add51a2e0947137e1a1da40e71b3dc5160b"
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
