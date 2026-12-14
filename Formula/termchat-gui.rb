class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.0/termchat-gui-v0.85.0-aarch64-apple-darwin.tar.gz"
      sha256 "7a5a7bbc77fdda70e61aeea3c6ad43852651c958318aeed47307657fc863a0ab"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.0/termchat-gui-v0.85.0-x86_64-apple-darwin.tar.gz"
      sha256 "9b9162a85498ae001c874d27313223d4032037bafb2efd25f2e50a25e256571d"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.0/termchat-gui-v0.85.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0610128719fe1702441312ab49754eeccbaf26fc7150489e2cd6737746937399"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.85.0/termchat-gui-v0.85.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2dedfa5fe0ba06745348fea55a258a82ee0b9881b6bc4ae95b68f21d3d8f296b"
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
