class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.92.0/termchat-gui-v0.92.0-aarch64-apple-darwin.tar.gz"
      sha256 "a1550645002cf15bde18f9bccd3d3e60327db5639db2c555a4582fd04948c5c2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.92.0/termchat-gui-v0.92.0-x86_64-apple-darwin.tar.gz"
      sha256 "e65714253ddddcf7e090225897637e3670c1a0045c5176ac3f9a4e6d24acc2bb"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.92.0/termchat-gui-v0.92.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f30b3b67d42490e89311a09c6ca3c5cb515bf217ff817fe9a9324f7db25d157"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.92.0/termchat-gui-v0.92.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9745f4a8f2c74f06766974370c18270abb24017e1d9161149fa79236dc17437e"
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
