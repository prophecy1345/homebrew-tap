class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.0/termchat-v0.66.0-aarch64-apple-darwin.tar.gz"
      sha256 "6d78868680680ff852869ee4818d1f29367eed72111b35c340880c13c81b5db2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.0/termchat-v0.66.0-x86_64-apple-darwin.tar.gz"
      sha256 "60428c642a1916ce0be0a4cb65d2faca858fbf1c2d0c8489d1c0719ad437e1bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.0/termchat-v0.66.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "160d2d5f0edbaddfe8be563e24c8517f8318a6875437bc7cf32f6be123516964"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.0/termchat-v0.66.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "32b584a33f538a6d28e159bc7b28c09ca44ea46de79361c2016f823298fbd770"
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
