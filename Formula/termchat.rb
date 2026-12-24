class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.0/termchat-v0.95.0-aarch64-apple-darwin.tar.gz"
      sha256 "49ae99a07e11b853d1e5e05498ed6e5af6ca99ea0d36128e41a9691cc8309b50"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.0/termchat-v0.95.0-x86_64-apple-darwin.tar.gz"
      sha256 "8f49f9cf107b4b17c07fcf16a04786c8e2d01b5df89a68cef54108fd400bf5bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.0/termchat-v0.95.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "be156cd0afe73aa250bf9e6c23b42e3ce63a496fc3ab77c71db2c3d9cd2cfe30"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.0/termchat-v0.95.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f1731b2facbbda3a8edebedaeba3605eb6b2210ff9699dfc12f81f711d1f65f"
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
