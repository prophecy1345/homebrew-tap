class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.1/termchat-v0.63.1-aarch64-apple-darwin.tar.gz"
      sha256 "92a50d61b9c5afb9d83fdb0f22823f98585db238dbf35ea3cb925e901a5339c6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.1/termchat-v0.63.1-x86_64-apple-darwin.tar.gz"
      sha256 "090b0d90c867b4859d31239082c35ff6829e4728a03ffd9754f3e5e05d5441a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.1/termchat-v0.63.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "401e3cf8454af49b98088e551837778a1307a2d2c3e33a4a13e13d32a12d04e1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.1/termchat-v0.63.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "db5abcf7b23c7258c25398714f77324400358a6c6ec6dc42b6a1147800ef81de"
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
