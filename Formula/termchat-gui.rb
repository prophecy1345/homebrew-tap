class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.2/termchat-gui-v0.75.2-aarch64-apple-darwin.tar.gz"
      sha256 "9cacbc7176056bfab053de66a66ea5d74beffce5d15105d63887bc65a286f14b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.2/termchat-gui-v0.75.2-x86_64-apple-darwin.tar.gz"
      sha256 "8aceb8e4852c371adeb86c5756e38a64ba589b538bfec18952826219839e866a"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.2/termchat-gui-v0.75.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f3ff659fb3b0b438b08f7e81f71fe9550b40bf11149442df84cabfcd2a3922c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.2/termchat-gui-v0.75.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff9c91608eab27619eb16628f86bcc86aadb216396914c9fdbc3cc0b1333291d"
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
