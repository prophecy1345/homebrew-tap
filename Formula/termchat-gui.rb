class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.1/termchat-gui-v0.52.1-aarch64-apple-darwin.tar.gz"
      sha256 "5a81ad03491dc6beb13efc2fdeb02b172f28adb366fe02e3900a240c142f4e79"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.1/termchat-gui-v0.52.1-x86_64-apple-darwin.tar.gz"
      sha256 "0a955f268ca58dfe657f129b9445df4365769a7717a6d9bfbc8645613e863bae"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.1/termchat-gui-v0.52.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "61d373db7a150e0455e545f0ca5a6539fe1a46c082733e14b4b3e0c9b9408fad"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.1/termchat-gui-v0.52.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cdab7ffa3bee61fbf0b3b8c622b5220606750a6ca10dba9c83582dc5628589e"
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
