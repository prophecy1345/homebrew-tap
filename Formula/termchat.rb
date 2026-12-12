class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.0/termchat-v0.74.0-aarch64-apple-darwin.tar.gz"
      sha256 "de2c0a81a1eaa9d71752bc5ab261d0282f060af54a7551e6d09a182697105a1c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.0/termchat-v0.74.0-x86_64-apple-darwin.tar.gz"
      sha256 "5a41158abfdfd7c347a838256046c1d5fc0a465b202c19868ff3eab54fdf0901"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.0/termchat-v0.74.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4170443519148eff5d759f904985d967e926c3e5f0d08bea1cc4468adb3fff33"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.0/termchat-v0.74.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51cbf041b2982c652971475a31aa49de096a0e8a293193ae2248eb0c5cbb0c35"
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
