class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.3/termchat-v0.87.3-aarch64-apple-darwin.tar.gz"
      sha256 "bd33d1796601c30e662683265dff2bc30ce9568ec21d08395fc3abb0c1880621"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.3/termchat-v0.87.3-x86_64-apple-darwin.tar.gz"
      sha256 "f22c6c61aafec281336d3972a72507c5432a4dd33d2ee5a26015df8b32b86707"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.3/termchat-v0.87.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8b2169d45b6c8cb2f145d0640e2c277d527dc681a3e1de12693ca007c20bf1bd"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.3/termchat-v0.87.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4b88a58678281029873281e3b47986b00015530c2c9d300e5734cb4177a95157"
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
