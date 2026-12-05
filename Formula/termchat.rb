class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.1/termchat-v0.57.1-aarch64-apple-darwin.tar.gz"
      sha256 "c0da2653469e3e6d19edbcff3452a3eda6e4914bedc1b491259287fb629d9b17"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.1/termchat-v0.57.1-x86_64-apple-darwin.tar.gz"
      sha256 "a11c093949ed1f86d788d5d1e13a41c19698a80bc1d9e4940c7f3fc1582e320a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.1/termchat-v0.57.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5fea56e4f5310bc6f401c63c64f329a94b953a9f8b28241093fbf1f8691a35a4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.1/termchat-v0.57.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "83fb7e4430af9d6e97a2c8d2668790d03c968b3227cddceba51bfeb1816b1776"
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
