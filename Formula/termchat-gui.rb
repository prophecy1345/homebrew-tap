class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.90.1/termchat-gui-v0.90.1-aarch64-apple-darwin.tar.gz"
      sha256 "b68e12a41e805cb4d97e79041b5e0f1317027c4582c6f504eb395e6c7aa66ebc"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.90.1/termchat-gui-v0.90.1-x86_64-apple-darwin.tar.gz"
      sha256 "67092478146740225010dae7b4b87dae402e391b58e6c0e33f8284c35a31682c"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.90.1/termchat-gui-v0.90.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9aea42b608e52c61bd78ce0d930497d168f0ba23fbbc6750e3ded6e57f74a50a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.90.1/termchat-gui-v0.90.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "225cdc4806ad803f8c56d175c999eb220a976b336c0e7ef46dfdfffe1f6b9502"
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
