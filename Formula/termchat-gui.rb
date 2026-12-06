class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.1/termchat-gui-v0.60.1-aarch64-apple-darwin.tar.gz"
      sha256 "cfad026c56feef175623e0d111b27328d9f0219aa941c992a615d5e1b53c204b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.1/termchat-gui-v0.60.1-x86_64-apple-darwin.tar.gz"
      sha256 "8cb3874c925c0d96fe7b83d4a213486b52482c24861a9f4694c67919ae400138"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.1/termchat-gui-v0.60.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f8b11cf63917e53cd01a29cd7ff8cf55e719b0f511b5361256de80993afc1c8"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.1/termchat-gui-v0.60.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "da4b288fe85e6683620fbce674cc9f3a560821e0219f13332a7955876b705ccc"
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
