class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.45.0/termchat-gui-v0.45.0-aarch64-apple-darwin.tar.gz"
      sha256 "5fa676f1f1f9ef097393b6a0950e72383d00ad2c882a7df4f09fc9d42f00a785"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.45.0/termchat-gui-v0.45.0-x86_64-apple-darwin.tar.gz"
      sha256 "ff9bb6495d4d13692b42dcf4b352a1776b04185c3cad36ba2d5358623272af9a"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.45.0/termchat-gui-v0.45.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "764e79177fb2b51bd3a02edf2bd00d1c83cb5ed7c975446ba34d38fa496f2c45"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.45.0/termchat-gui-v0.45.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93876040d4834e8035bb65027ab070216d1b77611fb4b6594595e2ffdc104b03"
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
