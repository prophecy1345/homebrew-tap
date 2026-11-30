class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.49.0/termchat-gui-v0.49.0-aarch64-apple-darwin.tar.gz"
      sha256 "50e2a2104995cb2fb08fac661d9a4a79b1676e58eee7495cc4c3ec3aaae163ce"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.49.0/termchat-gui-v0.49.0-x86_64-apple-darwin.tar.gz"
      sha256 "b6168128db080d7664fb5ec4340d1629e977944eea88142e067bdd888cabccf1"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.49.0/termchat-gui-v0.49.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2534b99a43ca299877f090c04be95e42fbc28c32aad490e986ae1c82efff6a7f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.49.0/termchat-gui-v0.49.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7b4e22b9c0fa69cd511fefd4e0e4cb2167cac9510503aea50a9fd2531a79257"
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
