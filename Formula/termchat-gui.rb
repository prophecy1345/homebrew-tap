class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.0/termchat-gui-v0.83.0-aarch64-apple-darwin.tar.gz"
      sha256 "032d36e248721ed3be069086bc5ce305b9852c45875dda34997415426f127f49"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.0/termchat-gui-v0.83.0-x86_64-apple-darwin.tar.gz"
      sha256 "1950e1ad11c138d3a28b829ab12695962c6380879093e05c58f86cc6028ef395"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.0/termchat-gui-v0.83.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f6c9b9c53e46ed76dd23b2bed6f6f471c1907170539444050e3827d4a0fc8e09"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.0/termchat-gui-v0.83.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b546acb08f10c589d9b1b99446ce44f435f24c106721f51fb0152fca7e8e9d49"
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
