class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.0/termchat-gui-v0.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "ac7911106e07cfe4767cce63dc3eeea3ef1dd78728e0ef17655f6cebf32f9819"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.0/termchat-gui-v0.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "49a22be4f6873a2cf47e45076911999ea821ba57bef85c0f1436c7d5967d5475"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.0/termchat-gui-v0.40.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "600e973909b655f32923a6a03bf9bce3cc7f9151e89487d1d92c960a6b454be0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.0/termchat-gui-v0.40.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f3671effee57b3ae4787c08c3cc57ebadede8917e01854f5a2b37a16478db8c5"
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
