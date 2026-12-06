class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.7/termchat-v0.59.7-aarch64-apple-darwin.tar.gz"
      sha256 "211325a3c9985a14738ec41cf2f6ec2a4da2e98de5b15d47b3ff62e0931ba002"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.7/termchat-v0.59.7-x86_64-apple-darwin.tar.gz"
      sha256 "fba44a0fa35b3b8b2a3b284615ae6be81ef382e4c03164e6daebadeaf223aa83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.7/termchat-v0.59.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bf250599f001e599baae109ac9696139824bf762383f09ae32ba96091775cd1b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.7/termchat-v0.59.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "671b3a20400c7190fd4c9944f943c0807d9d4cfc16dc91412f78a92f96f5c8ec"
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
