class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.1/termchat-gui-v0.104.1-aarch64-apple-darwin.tar.gz"
      sha256 "24a842a3398bf9d59df783bd1da0ad7fce0380084a32e0afed4209bddb91d71c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.1/termchat-gui-v0.104.1-x86_64-apple-darwin.tar.gz"
      sha256 "b3de45054fff28e6e31c91aba006753975e6cbe8142f4497cfc267a3fd045f8b"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.1/termchat-gui-v0.104.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83b6b1ebf16e599d2a1ebace14cc520f5b2bacfeacfb1364ce92b5602aef9db8"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.104.1/termchat-gui-v0.104.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2426a3fcbdd53c3c2cb4dd590101ac2c18bec04d26ac66c5e7ba151084ae3e6b"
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
      pkgshare.install "LICENSE.Hack.txt", "OFL.PTSerif.txt"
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
