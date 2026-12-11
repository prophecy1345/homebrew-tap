class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.2/termchat-gui-v0.70.2-aarch64-apple-darwin.tar.gz"
      sha256 "b752fc3b84e7138ef8c87a4f99cfa4e5a61aa7ceab0762de17c892f70ff748e7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.2/termchat-gui-v0.70.2-x86_64-apple-darwin.tar.gz"
      sha256 "9223e84730cc0329800e63f48c51c75c0de5439ec69ec89e74448760ca965838"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.2/termchat-gui-v0.70.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a31dd82563c2f17a7ee7dd67651ff5800c549ccdee82eeb3b2771301a6e793cf"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.2/termchat-gui-v0.70.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb1d88daf4fad27cf635d760a0780a8b874cf9bccc46302f29930515b7bb45a5"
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
