class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.2/termchat-v0.75.2-aarch64-apple-darwin.tar.gz"
      sha256 "e67bbf4b49e2fd808b07d2c21041aee431c259b5c281ee3e3d3c453135e85513"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.2/termchat-v0.75.2-x86_64-apple-darwin.tar.gz"
      sha256 "f71cd5dffc256dd74d22224cd5d0308e80976dedc25ba24160b1d0a3c59d7234"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.2/termchat-v0.75.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "96c32481152c442d1e6c28c8fd19a5f6a2f770a076063a33d518f50db2f4ae4f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.2/termchat-v0.75.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "915a7ae2164c88ce930037f025a78566484c90a9ffa2067a07f2a8b621d825cf"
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
