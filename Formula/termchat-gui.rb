class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.1/termchat-gui-v0.66.1-aarch64-apple-darwin.tar.gz"
      sha256 "2e3abafe2d94dd26dafd0de3298e429f0b9ee7abdcfdadcc346d57dc1e9aa293"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.1/termchat-gui-v0.66.1-x86_64-apple-darwin.tar.gz"
      sha256 "954ecbb7ef663481668bed1c3dbaae9b110dcee539f1eeaeea12a9d9d1b64870"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.1/termchat-gui-v0.66.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6821b85c22c54fc56b5a4761048ce759197870ea4830e12178c06f842a1c4d1c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.1/termchat-gui-v0.66.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b23226a35ad5057ccf01913dc6b6e4c181bc24e1ba1820cea286571729a8e9f"
    end
  end

  def install
    # lyrebird stays next to the program (ADR-015), out of bin, so it does
    # not clash with the terminal client's.
    if OS.mac?
      prefix.install "termchat.app"
      bin.write_exec_script prefix/"termchat.app/Contents/MacOS/termchat-gui"
    else
      libexec.install "termchat-gui", "lyrebird"
      pkgshare.install "LICENSE.Hack.txt"
      bin.write_exec_script libexec/"termchat-gui"
    end
  end

  def caveats
    return unless OS.mac?

    <<~EOS
      To find termchat.app in Launchpad and Spotlight:
        ln -sf #{opt_prefix}/termchat.app ~/Applications/
    EOS
  end

  test do
    assert_match "termchat-gui #{version}", shell_output("#{bin}/termchat-gui --version")
  end
end
