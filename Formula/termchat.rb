class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.0/termchat-v0.83.0-aarch64-apple-darwin.tar.gz"
      sha256 "30f84030f1abcfa8272b5a0a5e913d98a5e76f84eaca70a745ae64e9737e2244"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.0/termchat-v0.83.0-x86_64-apple-darwin.tar.gz"
      sha256 "46941e47b3f131e5c8ef715bc0285be01ba2a6c047854b0dcb5c1d12701ed5f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.0/termchat-v0.83.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac296f88bbca59096a6d023b9433c851ca131c680e5ef78197a00053a9ba36c7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.0/termchat-v0.83.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "88348ebf7e5130d2a3428f9a6c70667ea0fbfc6b793776ff3e5c839928b834be"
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
