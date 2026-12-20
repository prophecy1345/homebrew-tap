class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.0/termchat-gui-v0.87.0-aarch64-apple-darwin.tar.gz"
      sha256 "3b7142baba02b19752011cdbc8cfe41dc525000870198e4cd411ba62701a452f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.0/termchat-gui-v0.87.0-x86_64-apple-darwin.tar.gz"
      sha256 "526c101fa56bdf9da8bb2643dac2edc92182a3e10236d2cc408240ee65730957"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.0/termchat-gui-v0.87.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0b60b239cabd61e599a500a633ba8878a586484af98f99a917ab5a9d5cd0210"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.0/termchat-gui-v0.87.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9bb6f0ae508655bb50f16d04b180bd70b3fbfb994e9ccb19d7b11cde778bfc00"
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
