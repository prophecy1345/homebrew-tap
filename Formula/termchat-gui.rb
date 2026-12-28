class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.0/termchat-gui-v0.100.0-aarch64-apple-darwin.tar.gz"
      sha256 "bee1d640258c94fcb5227c174a58255a355517786244ca4b79d5e321295df431"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.0/termchat-gui-v0.100.0-x86_64-apple-darwin.tar.gz"
      sha256 "8f84a4250ae0df031b10348a342a9272aaf921feda7b3006ee50a53a756cca6b"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.0/termchat-gui-v0.100.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad28f072eaf4ffbdcd0911e1dc37991cc1a78ab3a0f033d96e9d0e06ca9fec1e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.0/termchat-gui-v0.100.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "687a80c4651815bc097828f1504d8641af7c878122490f2abfba2dab97bfb669"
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
