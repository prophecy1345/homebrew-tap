class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.1/termchat-v0.87.1-aarch64-apple-darwin.tar.gz"
      sha256 "f04dcc705d18b8527af7dbdc1738e08f1199adf674838fa4e0b8bde15a2613cf"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.1/termchat-v0.87.1-x86_64-apple-darwin.tar.gz"
      sha256 "67f875f2c420607a742e82e099716ca32b1535de9fa4904600e930b0b8c428a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.1/termchat-v0.87.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6de6c0bddb941baf21e52460b9651bdc4930af26f42b9efac9a628b8742b9512"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.1/termchat-v0.87.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63bdc0f60c136c888b442ed549a79e2081bec2a8c728e36b5718b28ab8990518"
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
