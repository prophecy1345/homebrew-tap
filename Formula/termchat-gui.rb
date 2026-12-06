class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.7/termchat-gui-v0.59.7-aarch64-apple-darwin.tar.gz"
      sha256 "8f6b6d59febb3c7976a5fe0d33c955691fbf323abb356b08566d85f4471ccd45"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.7/termchat-gui-v0.59.7-x86_64-apple-darwin.tar.gz"
      sha256 "d3539ddadea759fb0897569380ca000b9bc33f8521b2ce78f50d927ed7475f2c"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.7/termchat-gui-v0.59.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41d4bbcecb3d7b7f7c7a713345f0a2c3544060fb652821f7d8bda3d93abc1247"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.7/termchat-gui-v0.59.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad5ed92e6727411db40593f1b870251615e47f7192ab6f6c8335416efc95586d"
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
