class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.0/termchat-gui-v0.98.0-aarch64-apple-darwin.tar.gz"
      sha256 "462037a9efbf03c4e3a2e256f8110620ba66143cbf872a7aed04dda7c259409a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.0/termchat-gui-v0.98.0-x86_64-apple-darwin.tar.gz"
      sha256 "743c5d408bcbf49fdcb7922790f781f0b81300d5862b0b14cc3e4ceb531ae763"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.0/termchat-gui-v0.98.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b0f477b9f27e5815a5cb3d3c39f3d9ad15fd89ee6c91ce4e41d8b4320a2af12"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.98.0/termchat-gui-v0.98.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c883cfd4962f443b4e1612b1af4a737133cf758f21784c1842d151b3cc5d1ab"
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
