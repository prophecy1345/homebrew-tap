class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.68.0/termchat-gui-v0.68.0-aarch64-apple-darwin.tar.gz"
      sha256 "14464d387f95b618344d32b6e0e34ca301363b17c489816fb0677fec2dea8d05"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.68.0/termchat-gui-v0.68.0-x86_64-apple-darwin.tar.gz"
      sha256 "6ffc30295679f37cbff1555eef6f09c2a7f0fbeb55e24ad5f2817d8b5dcccbac"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.68.0/termchat-gui-v0.68.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99a46cf03e69445af01b0278ffc148fea27271ed39ae84f5d2ab38f374070555"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.68.0/termchat-gui-v0.68.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1f6fc6c0314543a34f315995bdc752365949066a91f681b9be79362339ff296"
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
