class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.50.0/termchat-gui-v0.50.0-aarch64-apple-darwin.tar.gz"
      sha256 "4479bf7ef7789ea28b62c08454132cf67ea551182479b9021a429dc2d20755b2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.50.0/termchat-gui-v0.50.0-x86_64-apple-darwin.tar.gz"
      sha256 "52ad81bc66974f7d5496b559054dd1fedab5c1776f74c82b07d25955db965928"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.50.0/termchat-gui-v0.50.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78c41e973a4ef8053137a3e9f3f4fcbc5fabe709179a1e8918c3c84547fddc83"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.50.0/termchat-gui-v0.50.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71fa807c0165f85fb721a6a864b7d7ac5a439d7f75ca10046a4baffa3757e03e"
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
