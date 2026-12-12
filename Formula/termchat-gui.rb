class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.0/termchat-gui-v0.75.0-aarch64-apple-darwin.tar.gz"
      sha256 "4df623cc70f1fa555f621be2747ac5646967a3dbb5423c4ce56d09206636faf9"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.0/termchat-gui-v0.75.0-x86_64-apple-darwin.tar.gz"
      sha256 "9adc105b0bbd710be3cf50f450630f2856aed165dd8e65ce050674cb07f59a6f"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.0/termchat-gui-v0.75.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a362235c23a7172c2f03a7f5f0b4c53721bbb50060f53e34f8a4dd2eaf8b520a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.75.0/termchat-gui-v0.75.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b9ace0f359e6e563c522f88f964ecbe046fa9eecf347aec48341e06b9e068c9"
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
