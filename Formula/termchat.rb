class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.6/termchat-v0.59.6-aarch64-apple-darwin.tar.gz"
      sha256 "f0f41a6226c018591a6a307c767fa48c07459f10bf8b4109cbe19de3a83f98c6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.6/termchat-v0.59.6-x86_64-apple-darwin.tar.gz"
      sha256 "4641f515f19c286c24456a8ad2029e23e8e119eb93ed04bf083f43a97de32027"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.6/termchat-v0.59.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "459bcee5ff9eec09a16faeb330b8780a9d43236a0d5b8081537603de0fa750d3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.6/termchat-v0.59.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9ea06b0f52fcb64769b1cf92b5ecd86ec21d9c0f6b31743d7d540fa73f6b80b8"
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
