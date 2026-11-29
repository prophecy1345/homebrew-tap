class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.41.0/termchat-gui-v0.41.0-aarch64-apple-darwin.tar.gz"
      sha256 "e9a90c7a6c87fc94736cf449ec8ecb1e726e0358095f961b3626b3b61f4a76eb"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.41.0/termchat-gui-v0.41.0-x86_64-apple-darwin.tar.gz"
      sha256 "324bae3c8ebe0fa1d189243f475d27d784ba4c23eefa8ac72da731dbda1e2432"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.41.0/termchat-gui-v0.41.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9680869aea699294e03261d501369f41c98aa6bf6e94c131906e0c08d6e630dd"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.41.0/termchat-gui-v0.41.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4dc076e315d36bd0b3d21e8017720bea3f9a405a56738c56d6e9bf4957002e6b"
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
