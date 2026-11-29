class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.5/termchat-gui-v0.40.5-aarch64-apple-darwin.tar.gz"
      sha256 "aebb817525f1c67bfd461a330f4f12e9e02a02449501ed317217072d4f8d1a04"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.5/termchat-gui-v0.40.5-x86_64-apple-darwin.tar.gz"
      sha256 "bf541617dc6ce243325e1d48569e19ab4994665ed000e13b20c7f1e72bffcef0"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.5/termchat-gui-v0.40.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "efa9d65910905f4148dda140ddaa38a908734ce27b66f9221494fded3f9cc22a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.5/termchat-gui-v0.40.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a527361ad94188ea92e6eda18d024a3516c604ad941a8739dc7f97b152360760"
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
