class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.2/termchat-gui-v0.104.2-aarch64-apple-darwin.tar.gz"
      sha256 "80ce97b5f24d604f356bcbacc155e1988ab781a8b8b37ac472fe6b18dde49848"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.2/termchat-gui-v0.104.2-x86_64-apple-darwin.tar.gz"
      sha256 "0b23d87ca058fa62e2da3630d2e527483c6e310614504a24c7c0c5924c2b0b56"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.2/termchat-gui-v0.104.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28fe0562a6880603f6d3d3802699671770723303b1130ec751b20db4e2134dd4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.2/termchat-gui-v0.104.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a5cb3c82646a119045cffa2deff825113bc96cbf022ca035469115e8d292555"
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
      pkgshare.install "LICENSE.Hack.txt", "OFL.PTSerif.txt"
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
