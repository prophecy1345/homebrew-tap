class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.6/termchat-gui-v0.59.6-aarch64-apple-darwin.tar.gz"
      sha256 "e660862d2fb0463fced928bfecc030ab94a2bed362e84df386c57df538410334"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.6/termchat-gui-v0.59.6-x86_64-apple-darwin.tar.gz"
      sha256 "76e30982fc24e4d568ebeaab63b41e2ce0bed684885cde6ca5bbf43380b22f43"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.6/termchat-gui-v0.59.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ecbada5560b2e2253630a5635820d9f41b8f6d5fdb570def3c132d2803aa7a06"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.6/termchat-gui-v0.59.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "29e7efee0788a25ccc42d08d3f93be72dd29a60944b52c853443db7a0eb51f64"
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
