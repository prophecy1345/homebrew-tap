class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.1/termchat-gui-v0.98.1-aarch64-apple-darwin.tar.gz"
      sha256 "3675e5d950fc44f4ec872ef751e8233b859f41f1509bf5b73cff09075d6312e3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.1/termchat-gui-v0.98.1-x86_64-apple-darwin.tar.gz"
      sha256 "b3245ac8cd4c2eeaf0c8d907f37b9d523f8a8d5487737d6a2dd9d5cfbdef0b2b"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.1/termchat-gui-v0.98.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df9307c59dc62cf8897a0c5333860493c0f462fc98a1ed7f940304d54488832a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.1/termchat-gui-v0.98.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dff94a564d04ae0922bb00ba7d3334161068219b64d4180e13a77c74c3482ac8"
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
