class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.46.0/termchat-gui-v0.46.0-aarch64-apple-darwin.tar.gz"
      sha256 "b227c6a02fa84e977b564af4d8fd0164bcbfc3c66a8166dfb2bf572444a3bce5"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.46.0/termchat-gui-v0.46.0-x86_64-apple-darwin.tar.gz"
      sha256 "da553bc03c8ac89a93b84f4cc2a2ac64276cd4117770574cd561ad141a6679d2"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.46.0/termchat-gui-v0.46.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de2b36ab5ea61a322399cb6d65b95b53c11cf09df9c5f95b6297a0ced227e963"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.46.0/termchat-gui-v0.46.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5e7655f160178a64505374b1aaa04b2c0f5bb276dc2746b9b607d5303e861c3"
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
