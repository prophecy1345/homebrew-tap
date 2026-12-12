class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.0/termchat-v0.75.0-aarch64-apple-darwin.tar.gz"
      sha256 "e2614af4d7a6391158b9294aedba4bc202834c4bcf86160e27489c37984cc131"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.0/termchat-v0.75.0-x86_64-apple-darwin.tar.gz"
      sha256 "76f78f23694ac3501903021246d115834a50a0f686405079211d98b02b476821"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.0/termchat-v0.75.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8e4f4397c4cbabc07d1d9488e7e897ba5d85df2b679c710700ac8dc8d75f0f1c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.0/termchat-v0.75.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81b13e0eaa6fc66279910d71cc7ad4e5b8c59e18f9c67cf7a5bbbb30438ff540"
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
