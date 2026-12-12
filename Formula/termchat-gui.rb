class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.0/termchat-gui-v0.74.0-aarch64-apple-darwin.tar.gz"
      sha256 "50063cef7a118a469b646ebc4b85f530daaaa7a1765b0094b4774dc8f92e4c58"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.0/termchat-gui-v0.74.0-x86_64-apple-darwin.tar.gz"
      sha256 "ba8fc5235147c36b27d8e13c13866374990a3d97475ff25b7d11795b00036c30"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.0/termchat-gui-v0.74.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6782f288025a2ca5a856ed1a8862e572aa4b941d8306b2fcaadf55072881a163"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.0/termchat-gui-v0.74.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "937e00f08b99b23bf2d032dcda1640d62c335d7337667604431cdd9b006edd66"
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
