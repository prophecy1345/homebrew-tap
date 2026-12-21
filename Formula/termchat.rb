class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.4/termchat-v0.87.4-aarch64-apple-darwin.tar.gz"
      sha256 "9a1784364f8f4bc8be5bfacd0c46e84ab4f959f305462f3e18f0c7b2a54b44f2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.4/termchat-v0.87.4-x86_64-apple-darwin.tar.gz"
      sha256 "01b327b925c570cbf2eda90b4163d5f5b539988b9f554f02d32e2409702f7604"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.4/termchat-v0.87.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bad57705e178be80a6398222c664cd09a38580e774f1eadfe75ae7c01e9d2b91"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.4/termchat-v0.87.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4a6fa5931a88d547275053bf089754da39687cd12606eff4b7042274e0f301d"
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
