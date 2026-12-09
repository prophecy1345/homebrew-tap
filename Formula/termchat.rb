class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.1/termchat-v0.66.1-aarch64-apple-darwin.tar.gz"
      sha256 "d9e6ce66765e457542801ff72aea65ac4d91ed2dee6d142e602e75deb886c21f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.1/termchat-v0.66.1-x86_64-apple-darwin.tar.gz"
      sha256 "f3d2e7b62a79acc8cad2ff305286e061852d6e4ab88f3066c1945096d635c852"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.1/termchat-v0.66.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cdab5c97e1537e50993cc1f73d4c8de5b9516dc9c48af3e6447c4eb7dda1b918"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.1/termchat-v0.66.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de3e8503223499c9e6bd3bdbb8dfcd4bcca69fe380ec931c775e5bcd6ae9bf0b"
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
