class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.1/termchat-gui-v0.59.1-aarch64-apple-darwin.tar.gz"
      sha256 "922d3d455bf66b05001b630192e87b3a43dc2a1849b1ebc68934d3d8c008af26"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.1/termchat-gui-v0.59.1-x86_64-apple-darwin.tar.gz"
      sha256 "fc8d3faae3386fd5e59e1033ec84d9a3d22f19f2806deac25fb9d9ca9926b182"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.1/termchat-gui-v0.59.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bfe08dc9cf02428cc1e26e5448451a7b4153c6393359969de34515104a49a22b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.1/termchat-gui-v0.59.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1fb3a6afac7acda725aa400246b513d8b468eb892df6fc10b603a037baa173f3"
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
