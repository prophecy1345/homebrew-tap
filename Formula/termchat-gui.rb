class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.53.0/termchat-gui-v0.53.0-aarch64-apple-darwin.tar.gz"
      sha256 "46e82573ee14bd03384a49435ff8babaacccc8825958d24e184dbbfdedef2ea9"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.53.0/termchat-gui-v0.53.0-x86_64-apple-darwin.tar.gz"
      sha256 "58f597ed5b25735b838cb278f31900f7b1ed35f3a782a0124a167e04ab9aa050"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.53.0/termchat-gui-v0.53.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c3e22c6e42d04170bdf0e99fc80284bc08204fa54449df53a1aae546dd7e03f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.53.0/termchat-gui-v0.53.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "841463c14e7224551767aed9c0cefa8a47f3dcd0284d4683c92de4a9951c6184"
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
