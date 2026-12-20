class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.0/termchat-v0.87.0-aarch64-apple-darwin.tar.gz"
      sha256 "4c47353acd6b917b60a267fb2c51c3899341201fb3dc0ecc72325b129a3191e7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.0/termchat-v0.87.0-x86_64-apple-darwin.tar.gz"
      sha256 "36592449fa407f3d9828d730b420c9cdf26c00e534654dcccdf364d65e9e570a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.0/termchat-v0.87.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6d43d47c7bc2c6863ffbc3c979994401dca86e5c0b04c9b1e41753a1183a6a27"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.0/termchat-v0.87.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ffe1b74f5302fca5d08e0c7c62174f3f30018a7077a45b549c0d81ff7b71ace"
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
