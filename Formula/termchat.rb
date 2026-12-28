class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.101.0/termchat-v0.101.0-aarch64-apple-darwin.tar.gz"
      sha256 "ab3b74425fcb3827a3b0380e4eda87bd70aba1a904972fa4137775362a56e867"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.101.0/termchat-v0.101.0-x86_64-apple-darwin.tar.gz"
      sha256 "d370172ee5660f3192c3e31d7dedbdc59581f4186ce654afd07c4f030830eaaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.101.0/termchat-v0.101.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b72808355dcfd19b56302778bc63d1aa6038f58c54ba7d36d09b7c5c312d6dae"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.101.0/termchat-v0.101.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "75b815e161ba1ea82021054dde4e89021f5b0ec41bf9530ca23989a2245c1668"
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
