class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.3/termchat-v0.48.3-aarch64-apple-darwin.tar.gz"
      sha256 "6ef337c0821eb2c26a4a772250cbc732944c33514a08a7683340fa647e653022"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.3/termchat-v0.48.3-x86_64-apple-darwin.tar.gz"
      sha256 "87b60107c4451489d8b3a3f351aea842643a4f2518da5d7a5510f9001e4c7a9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.3/termchat-v0.48.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "98a8e1151cd153a5eb8172f87cbeed9245292306d806bdf5a34e8eade0443baf"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.3/termchat-v0.48.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4c3ce87255eb75a894ad7e0bb4c589a50338ba224d97e15f4f9a1f70018e5a88"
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
