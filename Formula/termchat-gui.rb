class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.0/termchat-gui-v0.52.0-aarch64-apple-darwin.tar.gz"
      sha256 "fbe6f16eb4a31ac03778cf4167d032a36542f010430d3607f4d182ce03d86741"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.0/termchat-gui-v0.52.0-x86_64-apple-darwin.tar.gz"
      sha256 "75c6e42a6f97eea3f773c010c175c064201eddfd73bce5eff561fc1537d5d3a5"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.0/termchat-gui-v0.52.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea22a79e1d5624299afe192dae5b4b7cba6cdd9ea558e8529744f33dcfcfd766"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.52.0/termchat-gui-v0.52.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e2fc36847d85745de343c5b7ce7c666f591bca20e700366fa9e5645e26b5cb6e"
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
