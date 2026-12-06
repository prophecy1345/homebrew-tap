class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.5/termchat-gui-v0.59.5-aarch64-apple-darwin.tar.gz"
      sha256 "2b05b961a7bc44e47d4b17ad020e88a72d4d829146815f4374770602a0fd81d4"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.5/termchat-gui-v0.59.5-x86_64-apple-darwin.tar.gz"
      sha256 "d2c62b4b322e68936a26d8d1bcb7cfb259ef1d355b40e6c05556e48e1c6e0aca"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.5/termchat-gui-v0.59.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df62cf22e045b8bf6bbd7dffd415e79813f00bd936eef8a6c4ebbb8f404374a5"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.5/termchat-gui-v0.59.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d8c2a26b48ad990ee80ee86ae9fadb1e090f7a7cfef742a29ea64e37fe4b0113"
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
