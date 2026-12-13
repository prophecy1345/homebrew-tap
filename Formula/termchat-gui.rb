class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.77.0/termchat-gui-v0.77.0-aarch64-apple-darwin.tar.gz"
      sha256 "1f5ff98c69d7239e6572c27d95922db7dc7de4f1fcba5997e21df40242c5dbd2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.77.0/termchat-gui-v0.77.0-x86_64-apple-darwin.tar.gz"
      sha256 "2df7caebf93a47248fb9877431664bfd5ec504aac193f524f094551da15925b4"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.77.0/termchat-gui-v0.77.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba64f69f950c4fa3aaaf38610bd6d671ae328b5fad695f07e187abe3362ef5ed"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.77.0/termchat-gui-v0.77.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0380db35c9357f6457c889d486af64ef5e44b3dbf7701ab291383128f85729b5"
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
