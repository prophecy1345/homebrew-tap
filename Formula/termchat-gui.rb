class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.1/termchat-gui-v0.95.1-aarch64-apple-darwin.tar.gz"
      sha256 "cce42267cd01ad1a3dce3cc94074f025d118c2335803e83774a89d59a72fa45b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.1/termchat-gui-v0.95.1-x86_64-apple-darwin.tar.gz"
      sha256 "f57e93e1c220daac35fd80937a2699a52c8f04de6ef188ff2ab41ddffb247c0d"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.1/termchat-gui-v0.95.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ad3561e10c2537673460603e38a272509a7bd7a92df8ad5d58a1fc90dd36bb0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.1/termchat-gui-v0.95.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9840843640f57215ed497ba6b17e58b47bc873572e845272f114d26372ca4085"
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
