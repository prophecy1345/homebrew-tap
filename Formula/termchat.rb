class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.41.0/termchat-v0.41.0-aarch64-apple-darwin.tar.gz"
      sha256 "3d75d3845a1baa1259f4a738bf30605aa510c3b4340e04ff12b6f3f8555b852e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.41.0/termchat-v0.41.0-x86_64-apple-darwin.tar.gz"
      sha256 "2330ed0e7882e67641b278ce7bf1a590e894abb9215f2590a9e55daff51fb4ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.41.0/termchat-v0.41.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b183b96788a47b563693422d05128c9ec00bd09fca9bd97c36152e76e5d2e701"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.41.0/termchat-v0.41.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2192b8d377a2342e846413d45411805902e34b7c12286254ba65b7845d63cac1"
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
