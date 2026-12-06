class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.5/termchat-v0.59.5-aarch64-apple-darwin.tar.gz"
      sha256 "2040188ac6410f98a6dcbaee92a9e49fdf842d58e6ae6b0f704166f03331e6df"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.5/termchat-v0.59.5-x86_64-apple-darwin.tar.gz"
      sha256 "3f483a3bcfbc9fef8ab92981acb7cc65b2f01250f2015d0fdab4cb2252d80baf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.5/termchat-v0.59.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "141d51f52d97244caf5fcfe5499dc9ff0835936a58b20b3d44a6ce534a48aac0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.5/termchat-v0.59.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "36ae9261bffee9aaf154f2296cd21d04317f1e97cb4ac08a7edd67130e14f876"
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
