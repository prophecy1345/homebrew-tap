class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.69.0/termchat-gui-v0.69.0-aarch64-apple-darwin.tar.gz"
      sha256 "ae4a336d1c15b939a2e2ae8dbb4893e8c4da83fae361e8195cdeebf471e0fed2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.69.0/termchat-gui-v0.69.0-x86_64-apple-darwin.tar.gz"
      sha256 "b64722e0d3c3d571484db30e84909a0d2d723db0eec64af5b3a72b22d14138c5"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.69.0/termchat-gui-v0.69.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8677d56f0fe0e1c5a18c0b46cb8220ef5e567f00df78bc3ed46b78fbd2851c43"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.69.0/termchat-gui-v0.69.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f3cebe0d41026a05ac50c7c38d7738c3b808044e7f60541db45d93421c28595"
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
