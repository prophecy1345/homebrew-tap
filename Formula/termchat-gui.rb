class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.86.0/termchat-gui-v0.86.0-aarch64-apple-darwin.tar.gz"
      sha256 "e1f68943a9bbcfdf691e66acc094c804a2e4007e4db509ee3851c039e06cccc0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.86.0/termchat-gui-v0.86.0-x86_64-apple-darwin.tar.gz"
      sha256 "24431dfe7249be93ab14cfa08557c54ccc903b339ccdde5b7599116cda72be18"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.86.0/termchat-gui-v0.86.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "078ef9f5499cb8e1d163b6f7adb3f8361b5fb5768e2251d1589b9969f37d8f2f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.86.0/termchat-gui-v0.86.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc3f6bc7b409a70a1d3d1dac322e119cf0a003a6144ad71c56691adefca49a4a"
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
