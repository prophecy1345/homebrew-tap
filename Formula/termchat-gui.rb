class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.1/termchat-gui-v0.94.1-aarch64-apple-darwin.tar.gz"
      sha256 "ef513b9c0027677f554865e44e1d679b979254e821045fdb2ecedf4974717542"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.1/termchat-gui-v0.94.1-x86_64-apple-darwin.tar.gz"
      sha256 "7811a36f1115e2a91784fded2019f171a2aebabddce6fb50f0087b00862f2e1b"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.1/termchat-gui-v0.94.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d89f778866b6c2358b352fd62dd35b427618919951d6c01ff78b45e742a11f6f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.94.1/termchat-gui-v0.94.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6201a1c0c6d5bc6b53e9d65c5f549ba1b9bd2bbfffe18d5088389e3e4e54a7ec"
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
