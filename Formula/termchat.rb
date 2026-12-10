class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.0/termchat-v0.70.0-aarch64-apple-darwin.tar.gz"
      sha256 "0b1a4d8cbd121be3ba946c922a51a24536f7ce27fe9dac001745a6c7a391837e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.0/termchat-v0.70.0-x86_64-apple-darwin.tar.gz"
      sha256 "7d9068b554110d325823cac2a921dbb49d7bdffa745b8fad3443777d1d031690"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.0/termchat-v0.70.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "11970ee0944acb6228174d89e74c4f5f380c2f053aed7204aa0ba2679f94e574"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.0/termchat-v0.70.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1c7c8d95db49014d1dbc29e59aa52f442d6af350050e13fbbaf6bfbc767d4850"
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
