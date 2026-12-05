class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.56.0/termchat-v0.56.0-aarch64-apple-darwin.tar.gz"
      sha256 "e7c1c9e59bd331f4228cdeea7e7361d8ee3174ffa44ae358de1175d83805fe47"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.56.0/termchat-v0.56.0-x86_64-apple-darwin.tar.gz"
      sha256 "d7e9f07280833b01172771a3bf70d07259a594eb24ac5781bbf58b0eb74cd09c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.56.0/termchat-v0.56.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a7d5094d84a5e88afba0132eb1350b77a6687666ae444f7595a0daee40b5aca0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.56.0/termchat-v0.56.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cd2685fae2e884ff584631e6cc0ac7b2b3ce1e0ccdb3c4ce91fe205abdf861f8"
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
