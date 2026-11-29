class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.2/termchat-gui-v0.42.2-aarch64-apple-darwin.tar.gz"
      sha256 "1e9b1f83c0cd6aae8ab86f381eb35f6d4c62650bf43aef797be23c757fb6d3d3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.2/termchat-gui-v0.42.2-x86_64-apple-darwin.tar.gz"
      sha256 "f90fbbf519753ee984a38a83411e4fb19c85ce37e35002b1b2e88032b99fef0c"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.2/termchat-gui-v0.42.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57f91d4a0c9d99399be68622cb3c6383dc2178fbace0c94ec37a9e2f29218e7e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.2/termchat-gui-v0.42.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "356205df78efc896aed635b49877e50fb37a5421e25951da8b4d094a729d01f7"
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
