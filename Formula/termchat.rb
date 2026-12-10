class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.1/termchat-v0.67.1-aarch64-apple-darwin.tar.gz"
      sha256 "d2820d228f3013178b221c33fc4adb07e27c029d528a1d080490a41fb7323812"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.1/termchat-v0.67.1-x86_64-apple-darwin.tar.gz"
      sha256 "8a74db49da1548730d71a57d79472e2c69cfb6402f7671925dc124d70498a804"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.1/termchat-v0.67.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "befdc763e92250adac8b3fac98651f68b82fffba0c84f75ab9f16bd64d764f49"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.1/termchat-v0.67.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a1e842589058ab3ba036c9bc9f9dad09cc44e28afc90f92e19168a1b8ae3ecb0"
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
