class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.50.0/termchat-v0.50.0-aarch64-apple-darwin.tar.gz"
      sha256 "aaca3be3ff2aa712214de5c4d7f396b64bdfd8ea29de6c35aec4c4419538da1a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.50.0/termchat-v0.50.0-x86_64-apple-darwin.tar.gz"
      sha256 "28cb692519aa074db0844e1e957515dc360a9412e908f40f0ff4845650edb998"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.50.0/termchat-v0.50.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9814cb40ffebebcb04a6ea887e009050a4eb17a9b88158229513f959b346cf8d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.50.0/termchat-v0.50.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "27ffc665effdb5c102472eb625d22991f926ed0e0bef5cc543ba9e0bcdcb9320"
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
