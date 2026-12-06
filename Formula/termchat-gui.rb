class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.3/termchat-gui-v0.59.3-aarch64-apple-darwin.tar.gz"
      sha256 "67a4cceea47fd46ead51079104f79b2ea46a8421169905b49586b2821e1a55ff"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.3/termchat-gui-v0.59.3-x86_64-apple-darwin.tar.gz"
      sha256 "9543e59dddaf2199bc791af32dbcb2d93c886087634c0cc8c3921ccdd818a0c6"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.3/termchat-gui-v0.59.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e4bacdd7cf1039908085a0a96fab8bd52c81b18aa50e13f10a3c3351c697a28"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.3/termchat-gui-v0.59.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2dd6b740d9393d934cf85098723e4a39698135fad89cbe46c8a0d826304076d6"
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
