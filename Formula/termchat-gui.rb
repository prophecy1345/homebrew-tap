class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.89.0/termchat-gui-v0.89.0-aarch64-apple-darwin.tar.gz"
      sha256 "539c03fc9c62994f430f48f1755150cc6fb9b0df5218903741f9e2dd89ab67f6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.89.0/termchat-gui-v0.89.0-x86_64-apple-darwin.tar.gz"
      sha256 "721b380465cbbb5cf8c5e6e28fd48ff2e2074f3d8b78ac0584f50c78cbb0c97a"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.89.0/termchat-gui-v0.89.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f59141ef5eed366618ac43901d935b90239f1368651cb4d8d5ddfc552e28372e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.89.0/termchat-gui-v0.89.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39955102a0d02f1b25b086b110909026769344fd8b743d2d3f31049fe0181864"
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
