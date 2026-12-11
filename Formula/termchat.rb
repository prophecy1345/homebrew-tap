class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.72.0/termchat-v0.72.0-aarch64-apple-darwin.tar.gz"
      sha256 "ce6c2d599b2ad88ca8c7b29f6b4cc900ae390840df95530773b071e04952e2d4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.72.0/termchat-v0.72.0-x86_64-apple-darwin.tar.gz"
      sha256 "69839f50cc8dacb8f2ba70a681cd9a9a6ea9226c5d1ae9e0c0b697168a0b7c51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.72.0/termchat-v0.72.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cd9f2ed0c0713fe7f26473b579dd7b2407eb830e020a90d8a1c477622aa5557c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.72.0/termchat-v0.72.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ddaaffe2ddc50a8a9e91004989e5e24a516627cd2ea5883b4b49c60001420bb0"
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
