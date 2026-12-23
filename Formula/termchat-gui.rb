class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.93.0/termchat-gui-v0.93.0-aarch64-apple-darwin.tar.gz"
      sha256 "a5e10842038659f61c2b0658be21772a51c2ede92b101fd66525c9a315d8e339"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.93.0/termchat-gui-v0.93.0-x86_64-apple-darwin.tar.gz"
      sha256 "4f4a44385820dff045900e54e040ce197ee42037dcc5b73bf4d98edcd8463fbe"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.93.0/termchat-gui-v0.93.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "33b6849e22fd7a1c44c22cc7a63123d872ec0bf136b9116d37b6bdf46d7946db"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.93.0/termchat-gui-v0.93.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0e59d1b02a815bde34bda31261adc46cd6a75c62b76159d0d4b5711999aee13"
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
