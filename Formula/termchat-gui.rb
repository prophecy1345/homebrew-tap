class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.0/termchat-gui-v0.59.0-aarch64-apple-darwin.tar.gz"
      sha256 "82f53915bd2f9a875ff6a18e4238ce34d2fdaf2ead63ca93a1647f3e121cb303"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.0/termchat-gui-v0.59.0-x86_64-apple-darwin.tar.gz"
      sha256 "205e3fdad0a52c3563901680e01da8764eee4953f61a28622d6b543affc39e3e"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.0/termchat-gui-v0.59.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ebb325c8a9d5cda613c8470d89a5454dda0475366b8fe62a9f692e129b4b01ed"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.0/termchat-gui-v0.59.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "40eafabb5e28e9380d65665b38d7408e350a8878844fde9fa60055c8d25cba87"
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
