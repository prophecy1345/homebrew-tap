class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.2/termchat-gui-v0.58.2-aarch64-apple-darwin.tar.gz"
      sha256 "c80cd3c1cb6956b56f76fc738a31340fcbb3ef7ad50a8162b6df72429ef48a40"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.2/termchat-gui-v0.58.2-x86_64-apple-darwin.tar.gz"
      sha256 "63d09c3905fd0aca1d8d07b12ce1aeb9f8b8c75a75425dcd16f2d687b06a85c1"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.2/termchat-gui-v0.58.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21664028f944b39f9f1b063354fc9f0a25fb6cc674b3512b15033e72ee717395"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.2/termchat-gui-v0.58.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59d10311ccfe4538903600fc769cdc1f1b6b6780d9d0e79b62042c6d4ef4b8f6"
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
