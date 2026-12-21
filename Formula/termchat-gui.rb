class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.88.0/termchat-gui-v0.88.0-aarch64-apple-darwin.tar.gz"
      sha256 "d8a3a2305d93c24b9b06e79c2d55ff5841cfa89441f700e67c0700ef9973d07a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.88.0/termchat-gui-v0.88.0-x86_64-apple-darwin.tar.gz"
      sha256 "fb97d8da5c17dbf745e4274ae17ae21915f5ede3c6cc6259d6c7681fa9f086ce"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.88.0/termchat-gui-v0.88.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d03611dce50280d622dcba490ed9b6bf5d0fc7ad402236496bb32e9b1164d186"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.88.0/termchat-gui-v0.88.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06e279f8a9389ba0daecb8c669f0b3a6e9c8f3bb36782aa139b7c1d6d2b9aa90"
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
