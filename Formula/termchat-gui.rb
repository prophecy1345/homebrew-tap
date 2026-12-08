class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.65.0/termchat-gui-v0.65.0-aarch64-apple-darwin.tar.gz"
      sha256 "c6c22dbe741fac45f91cf7b82d4d90c2f0ed3d96bba36dfc4db4804b41133b6c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.65.0/termchat-gui-v0.65.0-x86_64-apple-darwin.tar.gz"
      sha256 "810b7ca99d6f5fd15d81cd775f34d0dcad7b78dedff746ed964d21808d8e0853"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.65.0/termchat-gui-v0.65.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f31b62de4d0ca0e05626f5890c11111dcdfcfd8541af357a771404cd25c567c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.65.0/termchat-gui-v0.65.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3fcf38ca6016f1c37d9b34b6d2a0e2cca84a58341d10c2a39633c4af5be6abb6"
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
