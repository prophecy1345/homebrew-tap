class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.0/termchat-gui-v0.104.0-aarch64-apple-darwin.tar.gz"
      sha256 "662ec7f7e491752f2ecd74664ae655eae370194ffc91aab96a14793150eb8a4d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.0/termchat-gui-v0.104.0-x86_64-apple-darwin.tar.gz"
      sha256 "9d5fe126cb2923a3be306ee4e30b6a18376c9eb8b0eda906376e2ec82d92134b"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.0/termchat-gui-v0.104.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "710d703197258808a6fc7c501d3eef26cfc0ed3f7449b34236b23df4ab4255ed"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.0/termchat-gui-v0.104.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "725504c47fcd979a328c8d1e494c298b1fe23ae2d995302e68bbd8d2642e21c0"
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
