class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.69.0/termchat-v0.69.0-aarch64-apple-darwin.tar.gz"
      sha256 "b6e22c1d60b1fd907ada6a4dd58a621b1f80802f579f70db941072fac8439bb0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.69.0/termchat-v0.69.0-x86_64-apple-darwin.tar.gz"
      sha256 "d4702aba313f9dc6ed4c6beed6f6425f347b5178429ab1799c8e1b87789028a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.69.0/termchat-v0.69.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3281ca2c790c343eb65f24c8fc3a47c7e981b60d9c0917c2491cc7976ad5f400"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.69.0/termchat-v0.69.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c6e5c8e3461a79d8bf6a49cb6ba10a7e5beeb270a683d7009284a47b35baea59"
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
