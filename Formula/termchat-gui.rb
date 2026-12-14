class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.1/termchat-gui-v0.85.1-aarch64-apple-darwin.tar.gz"
      sha256 "7ab29408be61c2fae6cc27bb47761b58d32740cdc167e3d0f2c23418c6541dfb"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.1/termchat-gui-v0.85.1-x86_64-apple-darwin.tar.gz"
      sha256 "b00ff376de2dc9d511260acf7140045e475f2ff88a8614a735ba32671ece1864"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.1/termchat-gui-v0.85.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9aad76fd1f4d12f39e31c066b2a54c4802a823bd3a0f86752c80f3e3242084fb"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.1/termchat-gui-v0.85.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12aaeeafa68575c63105ad2794e37e5e810fa29fc84fad03ac1dd76cd9f4c0d3"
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
