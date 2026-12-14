class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.0/termchat-gui-v0.81.0-aarch64-apple-darwin.tar.gz"
      sha256 "7e1a7931895547b01e4d527f3ac4b1d584655d765f27c683419888ef8bcde402"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.0/termchat-gui-v0.81.0-x86_64-apple-darwin.tar.gz"
      sha256 "db5d2d72ad1ddbc9b895866380377ce953a3e77a9f0dba95a7e6df54ccc5ff84"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.0/termchat-gui-v0.81.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "544c1dfb67ded80b6f39ddc3281d8b7dd17b9685c50536014b605185346d382b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.0/termchat-gui-v0.81.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9f51d90060b064f049a6e23d4add5587216963bea3f1d8e787ae027ac94e0da"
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
