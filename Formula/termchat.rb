class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.0/termchat-v0.71.0-aarch64-apple-darwin.tar.gz"
      sha256 "84dc0c2d5446f09fbd3c2948f83b6fd7fbff14f0ebdd79493a0b3a45e1604399"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.0/termchat-v0.71.0-x86_64-apple-darwin.tar.gz"
      sha256 "b7976bb7f523f9e347c5b49a05c2db7d3b959e7f7dd5fa4dc5449929c867320a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.0/termchat-v0.71.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5cc4a7b17c47c5e908d4effd8b951334c2062425b1877859f48a1ed515acc84"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.0/termchat-v0.71.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3aacb979f66cc8e57198d301173d2a4159bbdde19d2931c728ac3e1ff0d5a2a0"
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
