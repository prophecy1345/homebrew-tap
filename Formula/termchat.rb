class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.3/termchat-v0.40.3-aarch64-apple-darwin.tar.gz"
      sha256 "24277f9854ea89b9bb6e64390787086850b4e97499b185c2a6eae4c5c22bf65b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.3/termchat-v0.40.3-x86_64-apple-darwin.tar.gz"
      sha256 "7de5912c02d096b3667735c3631cdf49ded8523abdb3c871cc4468795a87a188"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.3/termchat-v0.40.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e9b1e4c1ed090d841ba58f47d20792ca5d58665db324c15afbc605dad68b4ea4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.3/termchat-v0.40.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c75f886072a83666722924f0cd0ba17d04a0440367b40f979df1bc5cc573610e"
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
