class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.97.0/termchat-gui-v0.97.0-aarch64-apple-darwin.tar.gz"
      sha256 "edf6337616b55a737f94914e38f5c6f4d45d1e97abcf007cda944c7ad252205e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.97.0/termchat-gui-v0.97.0-x86_64-apple-darwin.tar.gz"
      sha256 "b19c0addcfd30a43ed51415ed8a69044e89c426affbb98d92ed7bcd385145507"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.97.0/termchat-gui-v0.97.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09f836d0d717d03c9eaefaf2d7dcd19875f49b06a8dd441dc6fe206a7f4168c7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.97.0/termchat-gui-v0.97.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5ffa8312de4fcfcc72f35755bb90165641272006341c44e68291b5b915b4454"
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
