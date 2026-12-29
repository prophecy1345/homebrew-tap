class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.103.0/termchat-v0.103.0-aarch64-apple-darwin.tar.gz"
      sha256 "2065667893f0d9596f3e4ea9ba16fd688caeefc59584df4a9d762b6788297e4e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.103.0/termchat-v0.103.0-x86_64-apple-darwin.tar.gz"
      sha256 "8ae2186dab01027ef021ffe9004f3e841e6320b1c7bca2aaaf4346abca585958"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.103.0/termchat-v0.103.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9dc7cf299f04154d65bf720317c49caaccaee0184d232a26fc71dd17b7060535"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.103.0/termchat-v0.103.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b1aeb9d3916634a049b6d580230d7888d6372fa2a36c088c825490914e1996f"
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
