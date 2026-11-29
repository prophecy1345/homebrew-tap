class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.44.0/termchat-v0.44.0-aarch64-apple-darwin.tar.gz"
      sha256 "85dcb22ef47b3088f86eaa1c339b658c2545cc168f8ecd8bd62794ced7b50c7d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.44.0/termchat-v0.44.0-x86_64-apple-darwin.tar.gz"
      sha256 "98c7570bc1a13f0303618f62e9ff941b89d57fa5f4bb7c227b05634bd3d22020"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.44.0/termchat-v0.44.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0d4615a8f84f61499d0f9ad9a50b5422f850fbbf269cb8a76d69a3175af7664e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.44.0/termchat-v0.44.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "39cfdeff7115832c39ae93c349a0bb6555e57e5be4e311ae921c15111690b9af"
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
