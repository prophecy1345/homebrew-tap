class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.76.0/termchat-v0.76.0-aarch64-apple-darwin.tar.gz"
      sha256 "d691b86c9eea02532cb77f64ab08dd19322074a750aeafa2d88f5f67e5ae4e2d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.76.0/termchat-v0.76.0-x86_64-apple-darwin.tar.gz"
      sha256 "46825970274c4e029aadbc616ff0aac9bc39ed2614e3de04941cee3fb6ffd861"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.76.0/termchat-v0.76.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "41f405187a18ad6a0e1a477356aa8a6405a7bcda75194cb2d636afc872b714f0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.76.0/termchat-v0.76.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af6092c5334dc69394331fde42521b570de2f70430fec019240414748d5c5527"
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
