class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.1/termchat-gui-v0.71.1-aarch64-apple-darwin.tar.gz"
      sha256 "0d09a9ecb7f82e908968a8203ab0315c3aca800df687a5c6a6cc2edfc40705e1"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.1/termchat-gui-v0.71.1-x86_64-apple-darwin.tar.gz"
      sha256 "00754f26f5fbd12d82873d96d0fa496df6cf0ff45739c2742a9daf08e494e97a"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.1/termchat-gui-v0.71.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e9a87f14a13d9241b51c2f6be259bd3b9fa4b41c137130553a682bd2720c8672"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.1/termchat-gui-v0.71.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b48b1eaf0e2611f34d6114184ecb37320ff2a74a62ee3cf207bbdfb2dcbd45f1"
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
