class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.4/termchat-gui-v0.59.4-aarch64-apple-darwin.tar.gz"
      sha256 "d8d458167cbdc7a9b57704bdcbaaf0f141c50c622b1603d89e77c8df86c56e95"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.4/termchat-gui-v0.59.4-x86_64-apple-darwin.tar.gz"
      sha256 "16784c07c075d7fd2cb6831af6c82f3b8bce8d99d0fb75655afdd99e88cb1b06"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.4/termchat-gui-v0.59.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1a82d522589e0bf79cc605797efcb86e91f6959e05c7fe5b7038bb39303cf12a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.59.4/termchat-gui-v0.59.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c18c716f7d68a9f05549a772331181b119e246314c73f9a3a841b44edfa2d273"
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
