class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.54.0/termchat-gui-v0.54.0-aarch64-apple-darwin.tar.gz"
      sha256 "c66a966a75f728bc2e2488446e8c073f5132fa7e26170ec66441bd50bcf646c5"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.54.0/termchat-gui-v0.54.0-x86_64-apple-darwin.tar.gz"
      sha256 "3963975452fa2d0ebab4047cc446edb2ab013e95e8d4e5c15fd0051635ab027b"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.54.0/termchat-gui-v0.54.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82ea8ec6584ee289ecf1475ac72e6da562e7780ca7ece8707386e2cbe89d0bd2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.54.0/termchat-gui-v0.54.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e934dc036394262b5a9227a3639b28d06928bcb5ec5a71d866dbe9dc1b315597"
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
