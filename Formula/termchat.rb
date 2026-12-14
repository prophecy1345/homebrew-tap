class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.1/termchat-v0.84.1-aarch64-apple-darwin.tar.gz"
      sha256 "eabf664e27bced3e763306925328aa66bf4963f3bb8f646efe37c71f381e84a7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.1/termchat-v0.84.1-x86_64-apple-darwin.tar.gz"
      sha256 "4dc04c4ef40bdb1ccab4fb0976717fc7974abe7f609a26039248c3b07a1899aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.1/termchat-v0.84.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "260dfc9c779af87b6d7e5eef69d8fd949a8c36dc30fd600d3fee87a7f4630f14"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.1/termchat-v0.84.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2f1fa21d37b54e4ddf17778169ebc8ac2b3f9dc71cd8922b1ae0d862f73b9a51"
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
