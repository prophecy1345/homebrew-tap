class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.45.0/termchat-v0.45.0-aarch64-apple-darwin.tar.gz"
      sha256 "bcfef4ac6165e9064553e6ce45c4b6009a0b9270f150d6eac99cc06415660ed9"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.45.0/termchat-v0.45.0-x86_64-apple-darwin.tar.gz"
      sha256 "25932900b477c6635806ee9fdcaf9efac4be5dc40e2a7a27fd58e65ffb7f1e41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.45.0/termchat-v0.45.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0179eec03479a938ec6c474e3e91bc0db0370904676382fc74a5581ab0bac023"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.45.0/termchat-v0.45.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b645e20707beda09ea9afcb62e914029fece943c6529de2a27db607af6a68955"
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
