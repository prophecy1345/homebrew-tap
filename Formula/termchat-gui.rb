class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.101.0/termchat-gui-v0.101.0-aarch64-apple-darwin.tar.gz"
      sha256 "957525094ef06f2cc30d8400417ae86bfab1502d225b90bb913603045451a889"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.101.0/termchat-gui-v0.101.0-x86_64-apple-darwin.tar.gz"
      sha256 "832ce846b8c1099cc847e66d77dcf8046fc82d527cf53be63df6f5c5dd826c1e"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.101.0/termchat-gui-v0.101.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "478b79c937c61e2e67138725d8306ff8e10e4b46043f6e3c6f133150d64ce9a4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.101.0/termchat-gui-v0.101.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6d34138d9f4d8801c680b05304828c4067561c798d591baedcc7bfaaaa2ad54"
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
      pkgshare.install "LICENSE.Hack.txt", "OFL.PTSerif.txt"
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
