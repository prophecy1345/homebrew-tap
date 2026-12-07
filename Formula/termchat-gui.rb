class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.61.0/termchat-gui-v0.61.0-aarch64-apple-darwin.tar.gz"
      sha256 "c10425adee646fd24d3f4925b509c3e1f14f0fcb21e2e68663a560b215e9265d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.61.0/termchat-gui-v0.61.0-x86_64-apple-darwin.tar.gz"
      sha256 "40e46599043d47fcd89414d6733b1d8779f439d99e693e1298afb947c99e05a2"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.61.0/termchat-gui-v0.61.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "131c3609286866f649b09c328711df6c0ddcb8e641d5ad86fb00d4e67dfa0a40"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.61.0/termchat-gui-v0.61.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e8589c612a7f3299b903563da32ca06064a7179b5f04fb42dea231080c1f5ca"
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
