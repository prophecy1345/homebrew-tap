class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.78.0/termchat-gui-v0.78.0-aarch64-apple-darwin.tar.gz"
      sha256 "c061d6fb63ab57f21b00ffd90d27ed11ade074eab268d0583b3e28cab9e27383"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.78.0/termchat-gui-v0.78.0-x86_64-apple-darwin.tar.gz"
      sha256 "eb6d376793d7d8dd12ce4e23fb0800892ef26d7eb21b5fa9ad2ed1d90998d906"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.78.0/termchat-gui-v0.78.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "324a4dbe70e16bb97bca9ac583a249d6ae2ee7d958eaf011d5310398a0067d0b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.78.0/termchat-gui-v0.78.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df5075e27a5937e6deb3dfc7664fd5829e30336209a3ae041e2c2df50b4539da"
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
