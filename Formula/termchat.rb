class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.2/termchat-v0.40.2-aarch64-apple-darwin.tar.gz"
      sha256 "ec7b1bbe376d19eba8c295d9033334e131ec2b8ce2515978101bb2078a9c4ba3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.2/termchat-v0.40.2-x86_64-apple-darwin.tar.gz"
      sha256 "16b4f32954c519976f86adff52e9cc4b236b16442ab3e670efd789d9e7226b8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.2/termchat-v0.40.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9813162c26efa591934ad37fbfc2afe47d40df769bdabe755c8348123d0554fb"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.2/termchat-v0.40.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c0f36f47a5b4231b8c8da92c8e076efb7e9bd189bbd8f3fc36bfccb83c1166a9"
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
