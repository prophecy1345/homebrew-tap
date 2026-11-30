class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.47.0/termchat-gui-v0.47.0-aarch64-apple-darwin.tar.gz"
      sha256 "e73922556c733ae6f609611ccd3eced3a1d304323cf0bde1efd845585b540734"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.47.0/termchat-gui-v0.47.0-x86_64-apple-darwin.tar.gz"
      sha256 "0f2e2c71a306d868dd02ec112b730613be8df575c54d676228c252db11e8d947"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.47.0/termchat-gui-v0.47.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95d8ded44042917298f28bb6869a5b0eed19cb6f990dd81c83d9e1d19c7e47d7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.47.0/termchat-gui-v0.47.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a11d131fa9c1ee8b4cf5964126df906baa7432ea72c49d7fcefed8934cecc3d3"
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
