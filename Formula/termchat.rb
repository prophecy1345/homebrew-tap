class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.1/termchat-v0.60.1-aarch64-apple-darwin.tar.gz"
      sha256 "09c2d98093babd62a04aa6834c4494805d38e981dbdadbb560626b7162e4d867"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.1/termchat-v0.60.1-x86_64-apple-darwin.tar.gz"
      sha256 "21eaac0d0dccd8ca837ccfcc6647a5a553e88dd5281918dbdf308ed7225c9f79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.1/termchat-v0.60.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5dce9d0c0c7601db42823d447aa61ee2a6415ff43a9126eca3a901c0c732eeb3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.1/termchat-v0.60.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "998273032125328ddcd0caf67ea7ab35274c0f23e6ac483e65bf0fa91238307d"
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
