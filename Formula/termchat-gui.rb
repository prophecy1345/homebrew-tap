class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.1/termchat-gui-v0.70.1-aarch64-apple-darwin.tar.gz"
      sha256 "0af3c5faa29fd30b71b0861eb0cf3fbe1619f955e8685b8b7e256c300a946f5b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.1/termchat-gui-v0.70.1-x86_64-apple-darwin.tar.gz"
      sha256 "91bc926b911282abe8ad56c9251c26fe3aeb76fc5817078615e04adcbe887f8a"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.1/termchat-gui-v0.70.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d28f85f72a28a849aa3b70064a419cc5081e8bb1cc55745e603d44778858534"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.70.1/termchat-gui-v0.70.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77d9a1c66fc5e0b6e776df557e9278a5bfcad587aa7b9f666ac342aabc6b5513"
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
