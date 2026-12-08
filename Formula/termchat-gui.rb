class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.0/termchat-gui-v0.66.0-aarch64-apple-darwin.tar.gz"
      sha256 "b5ccd7c6525d6981166faacd9592956abf394de9992b8e3dc1e6e6675cc7f407"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.0/termchat-gui-v0.66.0-x86_64-apple-darwin.tar.gz"
      sha256 "dde73d7dff7b5d043e515afadcb1498d221e3eab6cd8e49a71216696b19ab17d"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.0/termchat-gui-v0.66.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d33895343b66933c72cca1a0eec10807fa6c848c8b470752d0920064a8822346"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.66.0/termchat-gui-v0.66.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1078d4fca3dff7e62a412536fd3a569a505b93d2dd7c4ac27bce37de2a465125"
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
