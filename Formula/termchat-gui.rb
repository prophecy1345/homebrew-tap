class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.1/termchat-gui-v0.57.1-aarch64-apple-darwin.tar.gz"
      sha256 "2730380435564fadf5edf3d2ac2f846403c70f375b0ce45a16836cab3e8f6008"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.1/termchat-gui-v0.57.1-x86_64-apple-darwin.tar.gz"
      sha256 "9bca653f206949b891a51500cd4694fbc3cc105ede43d6569653b402021a6b0c"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.1/termchat-gui-v0.57.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "364a64c074f5b989e64f7d6b804bb1f62b2382ceab4ebe5de06b386081cbd286"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.1/termchat-gui-v0.57.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4db12e3cc45072feee3b3b7dc5191019a6c68c75d99aca536d15165954eb9a2f"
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
