class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.1/termchat-gui-v0.87.1-aarch64-apple-darwin.tar.gz"
      sha256 "c702f30977d69fad65659221c2d29412a12d64bda2f59bfc55c99fa4a93de45e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.1/termchat-gui-v0.87.1-x86_64-apple-darwin.tar.gz"
      sha256 "4fffa7f808c1eafa753e5a1e1f1d8f195f327bfefd1e0ef041f29e8230e72323"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.1/termchat-gui-v0.87.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7204af7f262e742ae22f057f313f6c427e667b7028737cd612b75459b00637f6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.1/termchat-gui-v0.87.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a281ff7ba0e29c86f95cf588d1405f6bba330d19c7db923f17d0702278ccd109"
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
