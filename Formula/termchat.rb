class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.89.0/termchat-v0.89.0-aarch64-apple-darwin.tar.gz"
      sha256 "c78f099a141928b79bcee575a4dd92aba79bd79784c8b8d46a8bb203c7c349b1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.89.0/termchat-v0.89.0-x86_64-apple-darwin.tar.gz"
      sha256 "b024fbf45a6e2402a7591131772b76eedaf7b5f43c2300426b6e7aa92173fce7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.89.0/termchat-v0.89.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a267e5d1c1107b79357a7a04df101e3c4c18f87ca23225d4d03470fe6c0f8b4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.89.0/termchat-v0.89.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8bfd6592199d3ee7a876305aac4d3ca98edb0c35579661bbc1ef35d7a2a165ca"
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
