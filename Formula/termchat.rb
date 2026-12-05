class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.0/termchat-v0.57.0-aarch64-apple-darwin.tar.gz"
      sha256 "fdca6f05ac396e912c184ffa892cbd2e1192807179f29a21aa20e8307053e349"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.0/termchat-v0.57.0-x86_64-apple-darwin.tar.gz"
      sha256 "535a59609cfd52df134d2059aade893115dbc1efd7b61376015f730bc3e35e62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.0/termchat-v0.57.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "19b9cff1750acbc544495beec6f6988f45e94866fccd404ebe458e21aae16941"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.0/termchat-v0.57.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "417a1496cfe84b6db43523bf7f04cf77202215d38d4c4e34fd090b9c07ed42bc"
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
