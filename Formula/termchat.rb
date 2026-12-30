class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.0/termchat-v0.104.0-aarch64-apple-darwin.tar.gz"
      sha256 "37e631024025427f732151715e057fa9b8d15e5409de83864836a7cca90c3254"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.0/termchat-v0.104.0-x86_64-apple-darwin.tar.gz"
      sha256 "c7482dcf8d9de4f7d955ee955560049b8bb4884922d56a19a7a412b382df38cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.0/termchat-v0.104.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dcf497abc2923ff53953e8197be56c190f58ef5ebd2af25fda2fc02d77d43381"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.0/termchat-v0.104.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ae458dab4538c77387b013bccdb9a584456f65ab8454d5e606c1b80687a6fcae"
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
