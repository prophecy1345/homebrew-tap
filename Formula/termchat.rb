class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.0/termchat-v0.102.0-aarch64-apple-darwin.tar.gz"
      sha256 "f9f431808828fc57a4d78e01f9687109bb1de7712b8c9553e23d11c3695d1873"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.0/termchat-v0.102.0-x86_64-apple-darwin.tar.gz"
      sha256 "b982c9b64aee01f654ea929f51011ee06f73e9e6f253d20fc3b2183a72bcadee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.0/termchat-v0.102.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ade9444db91e718f048e2b7ea078e1661152d752b9ec48bc921af26cf7183daa"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.0/termchat-v0.102.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be82cb1927269ccfc9571d3f4f16ccb1550c4a995ad3d4b9f1526f15a346b288"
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
