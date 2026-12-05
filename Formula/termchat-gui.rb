class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.1/termchat-gui-v0.58.1-aarch64-apple-darwin.tar.gz"
      sha256 "bd0883835b7e02ca79ff59804e96e00635118b5e0a4e2e1081ba34770582b5e5"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.1/termchat-gui-v0.58.1-x86_64-apple-darwin.tar.gz"
      sha256 "74a187d628add2a29cf8f1832c95f3bdddb80b7d38b4bc68dfc822ed98be24ac"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.1/termchat-gui-v0.58.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e38189d1c27664eabed93a39f1bffd6a3874cad5f372614b4a55a11fa5c215e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.1/termchat-gui-v0.58.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a664436399f7b19e6b99b14d31e4c478e46df46cf0429cdcaa0305d7c8511fa5"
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
