class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.76.0/termchat-gui-v0.76.0-aarch64-apple-darwin.tar.gz"
      sha256 "aa72b264f212d70b2df3a3e4d28993384a9237ab2c8902518c5c1cd46ce1cf8e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.76.0/termchat-gui-v0.76.0-x86_64-apple-darwin.tar.gz"
      sha256 "394227c385ff8fa7248e8af5e41d4b168cc8c6c86d100eff1f61cbe20ba5f083"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.76.0/termchat-gui-v0.76.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "276de1dff060fd0c03f465890d4a045b03ba0dbbbb8a81fdaffa5b8e95c7e3d1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.76.0/termchat-gui-v0.76.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f92b32906f2ca3e1cb460232e986148bb8bd82efe7ff64a9336ab8e1bc06cd8d"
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
