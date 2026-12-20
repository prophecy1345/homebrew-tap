class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.3/termchat-gui-v0.87.3-aarch64-apple-darwin.tar.gz"
      sha256 "92199279882deeffdd68a50face8047d5cdeb66dc58e786197ba6c2ce526fca9"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.3/termchat-gui-v0.87.3-x86_64-apple-darwin.tar.gz"
      sha256 "dab7fcf5972e5f7f685c8fc91846ae5fbb9e759cb17891713c21f6e027c1ce32"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.3/termchat-gui-v0.87.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6471a4045b95164ed2d1ee0b07a846544162d22208a29976980527993617e4af"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.3/termchat-gui-v0.87.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "783d3e0b96cd4c3a225f49ea7727751140a3e61381239c6dc997b6726d354ff9"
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
