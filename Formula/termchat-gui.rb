class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.0/termchat-gui-v0.70.0-aarch64-apple-darwin.tar.gz"
      sha256 "343384699673d86dd643084b5a95e22c35d77a3159a4976b919d55a2f0ba0e06"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.0/termchat-gui-v0.70.0-x86_64-apple-darwin.tar.gz"
      sha256 "bcdbb5c3e3bd2540291760a476ce785c82f289ad2ea2ed29694861239048c7d4"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.0/termchat-gui-v0.70.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7cc2b6ccf9ad2ab7828bcd012bb9433f3b6415968308fd5f911a8982a766eb0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.0/termchat-gui-v0.70.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7b3e9e0853e8ce10347e6b8fb6e384a6d762c734a2e7ee2e56e36d6e212f0c4"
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
