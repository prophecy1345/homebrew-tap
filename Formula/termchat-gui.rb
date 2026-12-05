class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.0/termchat-gui-v0.57.0-aarch64-apple-darwin.tar.gz"
      sha256 "d872f8b4fd8182e1c833d3109c23eb866708bf059620dcf1d95c499cbdd1580d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.0/termchat-gui-v0.57.0-x86_64-apple-darwin.tar.gz"
      sha256 "69327048035a5956abbfcfacf9e1f28c1ec55465c25d3b7ba1b9ccfa542be1bd"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.0/termchat-gui-v0.57.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e59482be2ab7f3aa92d8db005e9322aa4317f7d608c24975f36f511e43cc2f64"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.57.0/termchat-gui-v0.57.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "094578124de8f4353c5033b1d2e39aee0f596519fd1a04eec07dac8730902e88"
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
