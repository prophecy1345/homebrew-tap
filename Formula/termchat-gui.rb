class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.43.0/termchat-gui-v0.43.0-aarch64-apple-darwin.tar.gz"
      sha256 "b831df5662e29284d4bf299cf0d2cc88678ed26f3bdf8e891e5cc3ebfd913a54"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.43.0/termchat-gui-v0.43.0-x86_64-apple-darwin.tar.gz"
      sha256 "3294b153d7495fd3cc05e55079a9126671646dbf8a17e13b4d8d3b3a43705c87"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.43.0/termchat-gui-v0.43.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67b782f3b8c9131e67fd3986fb2819c8322394e2db460ceb77409137bbbb467a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.43.0/termchat-gui-v0.43.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a020ea5908032db1b40d03bfdc9d01b5eec1a39e856e09de59073c3f7c02379"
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
