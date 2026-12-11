class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.72.0/termchat-gui-v0.72.0-aarch64-apple-darwin.tar.gz"
      sha256 "231c72bb6d62820952c98af75a64ca4979c1f598cb1b931f37b31bf197c83219"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.72.0/termchat-gui-v0.72.0-x86_64-apple-darwin.tar.gz"
      sha256 "73e33423d7b77256075865a3cee5e6bc5c4d33fe04ab130b48c95c3ceee0f3a4"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.72.0/termchat-gui-v0.72.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8cd796c8f030e1084ae5fa9938e4aa3b9fe953accc95c3f66402b4a7e57e2488"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.72.0/termchat-gui-v0.72.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83164b2db4d3cb23aba0391ba35773e0697378e38451c7e9019e18d3ef1ea33c"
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
