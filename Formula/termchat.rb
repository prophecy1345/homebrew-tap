class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.4/termchat-v0.40.4-aarch64-apple-darwin.tar.gz"
      sha256 "bc503d27f420570da3404f8a66a659cf1958ad2d20efac3cdabfac738daab9e4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.4/termchat-v0.40.4-x86_64-apple-darwin.tar.gz"
      sha256 "a0441aa18187ac7f25d64ab31c836f9d3a58cc436bc44b25b7ec39dbdf7eaaf5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.4/termchat-v0.40.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "86ed13e53c560903d809f58f4afa6aa2d6ca4e7afec2d0436d859ce82ffcd118"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.4/termchat-v0.40.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "120eeb454b9b79c25fbc6a623ff0443fb19e339c1121cb79f0a80a1858ac128a"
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
