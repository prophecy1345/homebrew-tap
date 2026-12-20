class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.2/termchat-gui-v0.87.2-aarch64-apple-darwin.tar.gz"
      sha256 "f91673d744e51c6845c0cbbdfe0189d175cf5fea18d77939c3db4c80b1ef2718"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.2/termchat-gui-v0.87.2-x86_64-apple-darwin.tar.gz"
      sha256 "5503e873092e2d705f51997a10a1b5ae2ef72040740ffa90beb4586f46d69565"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.2/termchat-gui-v0.87.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e1bd202ba0245120de89f7b0479144532c44059982295bad08bdf92ac3cf4b1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.2/termchat-gui-v0.87.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca054e5df9f8700398e8ac448ffe750e0f26ede0958fdd14b0fef2db492c5d6f"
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
