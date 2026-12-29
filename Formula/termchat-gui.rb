class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.1/termchat-gui-v0.102.1-aarch64-apple-darwin.tar.gz"
      sha256 "71618822c4178daa1032ab9d91865af8d45357fa196195e1892a7cac347277f9"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.1/termchat-gui-v0.102.1-x86_64-apple-darwin.tar.gz"
      sha256 "07988436e3cfe228ff8d6abfcb948bd4d8f7740835e0111b2246433f3c225187"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.1/termchat-gui-v0.102.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2bc2b28d1eac4dcb767da61dabd1783e5a37b62b25c72d61160dd2a2663e00f5"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.1/termchat-gui-v0.102.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec82a1e6960eae2e416cbf5ec4ddb958be09c2f58c2284cab6aeac47ac96ff08"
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
