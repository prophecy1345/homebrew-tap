class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.68.0/termchat-v0.68.0-aarch64-apple-darwin.tar.gz"
      sha256 "dc4c06328f2d7ac72aca9137cd030697531d4e6330a361109b464438f1d60260"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.68.0/termchat-v0.68.0-x86_64-apple-darwin.tar.gz"
      sha256 "b56766ac2771711432db29676c1e4a28be25ee99fa16d7d61ae4693d31d44b42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.68.0/termchat-v0.68.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "49d23d6ff430aae2d12f9cd584ff03fca0629d8e289530530a24c34842be3dc4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.68.0/termchat-v0.68.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "17bf957f11f843c666dcd67edbcff75f6c5cd2763a5795fd1e84c5cbc722b0d7"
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
