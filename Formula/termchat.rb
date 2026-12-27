class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.1/termchat-v0.98.1-aarch64-apple-darwin.tar.gz"
      sha256 "8f42bdcf585c45ba307f253f6e24ebef36553bb9fbc766c3204955bf1ab0bb50"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.1/termchat-v0.98.1-x86_64-apple-darwin.tar.gz"
      sha256 "801505b448849879b8d5484ff4aea615cbc335a67d9fab910a9e1804455140c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.1/termchat-v0.98.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aaac9827702f6410991ea9767a960c521aa65e78141ea9f1c2617d7a487592ce"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.1/termchat-v0.98.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b05cf62bb5ee8b0e3f571081afc7135c99a14f2fd381f8ab64bb75a865a7ce4"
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
