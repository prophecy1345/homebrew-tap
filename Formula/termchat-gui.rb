class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.0/termchat-gui-v0.94.0-aarch64-apple-darwin.tar.gz"
      sha256 "268a0728618d19c05c370f818cd4482d4bddabf6fe4a17cf54da0bf36e0d4b89"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.0/termchat-gui-v0.94.0-x86_64-apple-darwin.tar.gz"
      sha256 "c2a29ff28689df2e363002d98acd07b782ce2b89034c801756a82380221f5624"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.0/termchat-gui-v0.94.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bffafdc75b0ff4a5ceb80ab2da8aba3435fccd830568e954363e06baa033098d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.0/termchat-gui-v0.94.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e869159230119405ab7f431b4a4bacaaaf8d26c626e4620faeacb70b74e1d9db"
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
