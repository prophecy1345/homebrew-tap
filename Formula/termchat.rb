class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.80.0/termchat-v0.80.0-aarch64-apple-darwin.tar.gz"
      sha256 "b0ca78ed5438a7ae2e68e54574a9b36e5b365efd2ac3c0d7354b4823149b0b43"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.80.0/termchat-v0.80.0-x86_64-apple-darwin.tar.gz"
      sha256 "99bc022023028424f08d6b3334784a3571c44f893176244e71017c2ed248b467"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.80.0/termchat-v0.80.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a674209c38173765801765352cff3dfe38c3caf0b193e4c25807bc8310972769"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.80.0/termchat-v0.80.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "54c9e22d873889e3000a35175a5ddae18b3ce6441442ee010d17dc9e8e48dbc1"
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
