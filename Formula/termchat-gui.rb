class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.0/termchat-gui-v0.42.0-aarch64-apple-darwin.tar.gz"
      sha256 "9b295d8f621d0ef07d09eb1d3eba258c80ffe8d0f282ec8b2e7dbd646c30902d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.0/termchat-gui-v0.42.0-x86_64-apple-darwin.tar.gz"
      sha256 "5a8f81dbc05d63c47bbcb3a2cdfb19fcfb9c3c07f998e32d45d357dffe5efeb0"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.0/termchat-gui-v0.42.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63deaa518eb512461833dff4e6dd70a4792589e06b15b7ff545bc3eb763c9422"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.0/termchat-gui-v0.42.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6016f9d50d725e7e39a6b1f4b23e63c30452efabf787e63829fc5b482bcb2c09"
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
