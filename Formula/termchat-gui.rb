class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.0/termchat-gui-v0.63.0-aarch64-apple-darwin.tar.gz"
      sha256 "ecf7b9f9df003c72ce18de4ae910c3eb1d0985056bcef67d90bf159aa8695b53"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.0/termchat-gui-v0.63.0-x86_64-apple-darwin.tar.gz"
      sha256 "069fb1d796ca45b16f08dc96e8edc3c62fe16d8cc3b1935d5cd90eb499070e2d"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.0/termchat-gui-v0.63.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d37a66ca50484d7b83ba9671caa3c36dd68624a4050bcb0db499edddebbb03a7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.0/termchat-gui-v0.63.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec92e26c6fd086bfb8394eec86dbeea63eac4c96465044b520d838e511b1a5d0"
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
