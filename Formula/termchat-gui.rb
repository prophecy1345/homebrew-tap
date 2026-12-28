class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.1/termchat-gui-v0.100.1-aarch64-apple-darwin.tar.gz"
      sha256 "cfe7bb51af4850f2463f02f314cf38299d5847589eb1b38662d003355b8a33c7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.1/termchat-gui-v0.100.1-x86_64-apple-darwin.tar.gz"
      sha256 "d95c05bdc123861322f2bcef00548df5b9ff0f973008a826a722ea75f621a4e2"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.1/termchat-gui-v0.100.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f555c0bbf08381757de64027e541279ff55a35aa4ba337383929c58d231bc08"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.100.1/termchat-gui-v0.100.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba6f2147e3690940aabe34b14202cac2084156e7b3c8dcfec03b79e95b54beaa"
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
