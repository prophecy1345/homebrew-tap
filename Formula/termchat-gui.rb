class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.82.0/termchat-gui-v0.82.0-aarch64-apple-darwin.tar.gz"
      sha256 "68b7145626f6d3ebf5680a4b6967878851f70044bbefa253d85d517d34e8074c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.82.0/termchat-gui-v0.82.0-x86_64-apple-darwin.tar.gz"
      sha256 "996d4562aba1e30b8c873436fc828e68775cf6dacc5c1b1ead9d9b19816f5ade"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.82.0/termchat-gui-v0.82.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6ed53bc5c6d2221885d8e081cbbd511e514d5aa363f72ae9a91fae4f207383a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.82.0/termchat-gui-v0.82.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37004c5abac48795533a6c86e652cf9b47085333223b879e634e6152e72dabbf"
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
