class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.0/termchat-gui-v0.58.0-aarch64-apple-darwin.tar.gz"
      sha256 "c97efdba07658262172e82ab8a1edf906eab532347f7d92e22d0189409145618"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.0/termchat-gui-v0.58.0-x86_64-apple-darwin.tar.gz"
      sha256 "d0c21c51c6aa8a1faac4e0e95e8313239dcc7c8f3b1a0e5044d20d16045eec6a"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.0/termchat-gui-v0.58.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f4b6de7a6e8d3e3bcaa8aa3e11120b18d3cc2c8ecbdfb72a6e67a8ddbcc9be9"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.0/termchat-gui-v0.58.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2ff22132a07f76275abe42e0c4374508e2496c6f033396a3541fe506403a204f"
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
