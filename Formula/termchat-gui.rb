class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.0/termchat-gui-v0.62.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c0e5c423cdff236b2220c14e00e660d4e6f29a952fddd117f8a1e468c0ff475"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.0/termchat-gui-v0.62.0-x86_64-apple-darwin.tar.gz"
      sha256 "b5b6fbc6762195f6d9c9dc9a95b131d5a62c4f3a8b964c394a9da729b03dd603"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.0/termchat-gui-v0.62.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4bfbf8a483440787db90060771120b2d6c89ddd529ee505f5ef58caab5942156"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.0/termchat-gui-v0.62.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24e3c07145b2043dcc6880e52a89a3bc41f9cf1cf8237412d531ab38995dc1a7"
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
