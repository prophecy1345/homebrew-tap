class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.90.1/termchat-v0.90.1-aarch64-apple-darwin.tar.gz"
      sha256 "990dce4e56b5a3d68eec74eac50b74c622fa3bfa598ddd9df3ea4041c6335fd0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.90.1/termchat-v0.90.1-x86_64-apple-darwin.tar.gz"
      sha256 "8d4a048b093d7390f445258f6f5dea8618afde423f82804b916e4fb89ea959e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.90.1/termchat-v0.90.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f9633c9345d3f8e56b6500d0c56446a8d868407e3b6fb8ec20b4060fa0b13e73"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.90.1/termchat-v0.90.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9af1aa7f36b8fe784d6b9f9945d6aebc7abe8eaca9d88421fdfeff4034fa4f60"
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
