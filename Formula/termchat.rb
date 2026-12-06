class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.2/termchat-v0.58.2-aarch64-apple-darwin.tar.gz"
      sha256 "88abdeaa35f5287a5053f92f01b37a983a54aecbb26440542238e600cd5906bd"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.2/termchat-v0.58.2-x86_64-apple-darwin.tar.gz"
      sha256 "4917735df6bd91e0f983c8086c7749de2d13ea481c7e6e54b15df8c81ba4a501"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.2/termchat-v0.58.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bac72ae4c9965d8803f0d567be697d916395b2387ab6f0dbed75de14e509cef6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.2/termchat-v0.58.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "afbfac7fa919c2cce9e48ac01e9d04e4942982f13a693cdb2ebcb64e9680d03e"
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
