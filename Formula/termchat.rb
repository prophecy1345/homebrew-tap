class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.3/termchat-v0.58.3-aarch64-apple-darwin.tar.gz"
      sha256 "44c69411c7a68a9aeaaafe914800527f0bdc7c8f33250049c0d02cf2f2338fc0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.3/termchat-v0.58.3-x86_64-apple-darwin.tar.gz"
      sha256 "b6730dc9e66750aae443bd2c1eb7e5e77592d54659bad195ebc36506cd9c2aac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.3/termchat-v0.58.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "772344546caa2625acb7aa10a62a0173b9ae6e91bc8aa572a1b50a5e41952ba6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.3/termchat-v0.58.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8daaacb907411b1fbaa2a0f987ec41986eed0f870302e8d6743ac94345e782da"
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
