class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.0/termchat-v0.52.0-aarch64-apple-darwin.tar.gz"
      sha256 "6a9bff28a1e2aaf905c5af5160f1bda429ed9487c249b8d68737d17a368ac5b6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.0/termchat-v0.52.0-x86_64-apple-darwin.tar.gz"
      sha256 "cb54219a0003d2601f4132b9b14c0a2338818a2ff1b8dfe40de433225edaea03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.0/termchat-v0.52.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d4fba0039606c73aa30b2b71e34e7e3ac912b389268d56df660024f9a6305d8b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.0/termchat-v0.52.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d8b2d2107971dcef7c041e942cde9d54f0598072b69253a818975f9d5bda9aa4"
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
