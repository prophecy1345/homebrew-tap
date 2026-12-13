class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.1/termchat-gui-v0.75.1-aarch64-apple-darwin.tar.gz"
      sha256 "599248b29b7f2784257788d20bc4dd68d2a4236624976ac2dba9fca664dc49c8"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.1/termchat-gui-v0.75.1-x86_64-apple-darwin.tar.gz"
      sha256 "b05afbebd419cd83366f40e5dbdee87d3283f001722f5a05fbec38c13b6a0503"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.1/termchat-gui-v0.75.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a218edf9d7f2a47acf18a2c7612a5e529f3040943b5b0fdec18f363328c6c929"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.1/termchat-gui-v0.75.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9f23cd34e22dea82b3bc4c2eb5d67539a659c0dc450f624deafa17215766bbe"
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
