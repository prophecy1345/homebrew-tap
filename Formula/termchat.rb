class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.1/termchat-v0.62.1-aarch64-apple-darwin.tar.gz"
      sha256 "c0a6345fb33e9a2945b5d21977c7d9e07e2bae691cffd010d388338bccbf1ab6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.1/termchat-v0.62.1-x86_64-apple-darwin.tar.gz"
      sha256 "5c10a2f61fcd0e5fe110d86d7633b2294c1262760f68c328611bedd3f70f3aa3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.1/termchat-v0.62.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "273fbcd5707b211cc36df42514f68915d91a34cb4e7bfc3215033ec625cc4db1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.1/termchat-v0.62.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "512719bdb4d8043840e8c1b0fae9e56188090622a0f6b6e93360882740f3a860"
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
