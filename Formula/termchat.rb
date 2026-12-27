class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.99.0/termchat-v0.99.0-aarch64-apple-darwin.tar.gz"
      sha256 "00d2480ce88569f8a56489e84edc994bc41113f70d0b0d969b05b971813473be"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.99.0/termchat-v0.99.0-x86_64-apple-darwin.tar.gz"
      sha256 "f9635d65423f5b74d4efe4798f9c7e8f9617c32d3d989f9aa192dcde42544158"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.99.0/termchat-v0.99.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5881ccfba7ca7c90b9e4be0236a386814bbf7278cec28d347fddeb819ac01388"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.99.0/termchat-v0.99.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a36a2dbd84277c14cdc12c99952c4fa628353df1b807d60aba15138f680ab2e0"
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
