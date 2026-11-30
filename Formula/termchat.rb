class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.49.0/termchat-v0.49.0-aarch64-apple-darwin.tar.gz"
      sha256 "fec67117232af4faa7ea891d684df9fca76f4767a57c25384a6a09f7a226dca2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.49.0/termchat-v0.49.0-x86_64-apple-darwin.tar.gz"
      sha256 "2200429a98d2ebc16b3ab668a68d6fdf08731b8497dc69df39f4759fa0533f9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.49.0/termchat-v0.49.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fcdc27a6c735e33b2345026a894344379ac31dfbcae7618005675ca73b8e054c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.49.0/termchat-v0.49.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08026a6e4029e5feb7da118657dc27b4cb86f7a8c953a4cd34f08ea6ee3b6066"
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
