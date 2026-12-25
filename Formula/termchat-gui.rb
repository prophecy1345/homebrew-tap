class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.96.0/termchat-gui-v0.96.0-aarch64-apple-darwin.tar.gz"
      sha256 "61ed3499ad37f31d76a64c217df4c0e577d50411ce5ce0a2a8863fb79ae7217e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.96.0/termchat-gui-v0.96.0-x86_64-apple-darwin.tar.gz"
      sha256 "5f703864d3ea1faddd516bc656ea95792b3655b416e275ea3caff18afe2d0c4f"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.96.0/termchat-gui-v0.96.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f91d12184d40ee507c7f4ebbd0e5b7f5dfe2d873c17bcc0d4c99671a3c166590"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.96.0/termchat-gui-v0.96.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64558718872cd61459dd4f4890e29ea47cdcc895a3c23c69473f2a40bff297e0"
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
