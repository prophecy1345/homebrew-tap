class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.6/termchat-v0.40.6-aarch64-apple-darwin.tar.gz"
      sha256 "7e06ba196baf85240f8838c02bb603241541bcab1a32567a3e349eb7a07f36a1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.6/termchat-v0.40.6-x86_64-apple-darwin.tar.gz"
      sha256 "f69019128408e7a6310ff4b0f10bdeac6e188d195a4665272e452ba05297446d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.6/termchat-v0.40.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b97b7fc7115dcba6a9b1b1ee8834804394464c77bcbdf2852bf8b57bdef10125"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.6/termchat-v0.40.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ba6322204cd78151222bf879d508617270b46e1fa9639bbfca89d6e7d8c3afe"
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
