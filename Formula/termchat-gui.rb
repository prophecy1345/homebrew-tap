class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.2/termchat-gui-v0.48.2-aarch64-apple-darwin.tar.gz"
      sha256 "83c1934337967eb7a4202c3720cd18d553ce8f7ee631a771f8cfa0dd06a11c6b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.2/termchat-gui-v0.48.2-x86_64-apple-darwin.tar.gz"
      sha256 "7b461207b60aa9215e195b99de9cc9776b9980c51445dc0854791993855e48dd"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.2/termchat-gui-v0.48.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2d170330cf03737a5d5071e4cd1b0e4c61e4b5b0969593a0e7a6c6223d1c0e8d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.2/termchat-gui-v0.48.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2c8d44483a0f255b783c480649613c5e6f787179874fadf9eeac5e5366dcf50"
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
