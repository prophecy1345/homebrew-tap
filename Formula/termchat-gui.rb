class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.1/termchat-gui-v0.63.1-aarch64-apple-darwin.tar.gz"
      sha256 "97af46b41d195f2cb6bc77cdc72c787fe893e2d99338a7d24f78810064c502bf"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.1/termchat-gui-v0.63.1-x86_64-apple-darwin.tar.gz"
      sha256 "8f48ffad461d968e33c73075b2a7bc0d459b63f4d90a188919b770d031bdfd3f"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.1/termchat-gui-v0.63.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "264b14681636f9aab331edefdcb037e92948fb1f045d735cea59a45ccf14ab1a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.1/termchat-gui-v0.63.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1bba257fc2db590fc0cf7c59b8687a357b6a530c15baa05cf1865d54c3209df"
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
