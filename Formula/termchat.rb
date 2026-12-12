class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.1/termchat-v0.74.1-aarch64-apple-darwin.tar.gz"
      sha256 "9ac9043b4e6a5a59e1b5a4fe81ebcc4b76933791cc2c9474524a75cab957b417"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.1/termchat-v0.74.1-x86_64-apple-darwin.tar.gz"
      sha256 "48c20f459168f3ed2ae27dbac3477c4ef291a79b4ff11ee153f6d7734e3bc7d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.1/termchat-v0.74.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "24cabdeec2afaea38437595b74c1bc6c5dc1611a4df6d55cfb62f2dd6d0faf48"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.1/termchat-v0.74.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "64ab5b6869daaaed619c19dabdcd3230771bb4653d89ad1d4fb68792be5a5849"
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
