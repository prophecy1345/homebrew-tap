class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.1/termchat-v0.59.1-aarch64-apple-darwin.tar.gz"
      sha256 "0d68dfa0a174733d587e09a30abb4a0423e65afa0d1ca2dda86df4ec4fd3a0b8"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.1/termchat-v0.59.1-x86_64-apple-darwin.tar.gz"
      sha256 "4bd6bc3881b390ab8f6f84d298e68ef20ddc5ee89bcca11f930c78ebec7a0790"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.1/termchat-v0.59.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "932c7807ca706437d6144d8c4b168177b1ceeab4d220d9da71bb0438d7b67b93"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.1/termchat-v0.59.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3fa699d33965f945fa8250183ca5662141f9edf8fa2a4ec04e40c97d46810f30"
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
