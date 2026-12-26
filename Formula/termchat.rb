class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.0/termchat-v0.98.0-aarch64-apple-darwin.tar.gz"
      sha256 "cf8e6f6c915d057fa1d5da4d30a03a440064fe4604cf04deb950402fb6b83256"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.0/termchat-v0.98.0-x86_64-apple-darwin.tar.gz"
      sha256 "50c6f5887422a12b8d6cbb1ea77ca0668a4bb905b4be036aebec8c9d34560310"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.0/termchat-v0.98.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b88481c248aab4ca29b4706ea1135428af06ce4e10b8349e2fa13ceeb09c78fc"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.0/termchat-v0.98.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "abac8054f3fbe6187ee0e9731c895f0c3efc865e9c18c41dc7a55e1359a4102a"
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
