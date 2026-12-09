class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.0/termchat-gui-v0.67.0-aarch64-apple-darwin.tar.gz"
      sha256 "0d03e0e153f35a13dbd94c6c57fbce2d3e74ab1f76c5a9e6fc61d02f4ab8338e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.0/termchat-gui-v0.67.0-x86_64-apple-darwin.tar.gz"
      sha256 "08eca756183c97af477398abb0559ae7781082f90879a4aec3f2d3d9d0cf599c"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.0/termchat-gui-v0.67.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "245deb3c663b2ca3970fd6f70843d8134f941186b96044279cbec473675816e2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.0/termchat-gui-v0.67.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6afef0e484cbbcb866f3c833e0a324e6ae3f6d35b0e509d3eb8bc0f267977eca"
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
