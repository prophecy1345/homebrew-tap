class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.2/termchat-v0.48.2-aarch64-apple-darwin.tar.gz"
      sha256 "0688eed7c12ea2fa43b2fa03ab2d003d70f02d7ba25cee0601686a16ff51803c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.2/termchat-v0.48.2-x86_64-apple-darwin.tar.gz"
      sha256 "79994bd5af9fd50b9eb33b352b4ef0f80671d633a8274e3005b0b2aa5fd5a8d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.2/termchat-v0.48.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e24ffc4c743770d3cc8c1889d7c9b62b0e511abc7d85f301ce610b93d9803203"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.2/termchat-v0.48.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a6dee23be73db1f49593db808fdd3c9f6fd2125075b799cb9b53469f3426605e"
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
