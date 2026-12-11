class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.1/termchat-v0.70.1-aarch64-apple-darwin.tar.gz"
      sha256 "84f80ce031ef25670f6a9a488f0c5a55f1c028cf975f07e1276ecc9d70565e98"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.1/termchat-v0.70.1-x86_64-apple-darwin.tar.gz"
      sha256 "534488064ebffcb9feeee148abf56752c0618070895a221956de075976185328"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.1/termchat-v0.70.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bef496bbe989b29c1667108fceb7abff1352ff07d33447ae59b3aad941f56584"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.1/termchat-v0.70.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eceac4a827178e838e0204b60c812430d4748e2ee2fd081aae4995dc39f745ff"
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
