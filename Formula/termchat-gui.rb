class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.1/termchat-gui-v0.40.1-aarch64-apple-darwin.tar.gz"
      sha256 "e3d8ed85cf8e3f906d2487db050121f79091c2d0b430eace943f279b83a8618b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.1/termchat-gui-v0.40.1-x86_64-apple-darwin.tar.gz"
      sha256 "2ef6f5a4cd7cc0147137bfeb52828668426920d4c3ee3adba2d41a745824610e"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.1/termchat-gui-v0.40.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a18910b3c68ceb3be874f9365649359d9445b7c602d4805b845dfc0da9a84cd"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.1/termchat-gui-v0.40.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "af26bb26aab14377488e2b4d0082619dba7e6ab715a9d197bcbca65e400ab207"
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
