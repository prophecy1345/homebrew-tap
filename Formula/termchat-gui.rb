class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.1/termchat-gui-v0.42.1-aarch64-apple-darwin.tar.gz"
      sha256 "7de0f83ed69e566563e6483df0802448f6ce08f541b45ddbb5c43f3569709f64"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.1/termchat-gui-v0.42.1-x86_64-apple-darwin.tar.gz"
      sha256 "4f2f383a57cffd407e5f09e993fc72729ab2f87f20778a7ea676e6e84a0dfd80"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.1/termchat-gui-v0.42.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c293ff8168cb708d5d4fefbc409071746d46322d88d6f479a14437a90db4a53"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.42.1/termchat-gui-v0.42.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4fa390726e7a1e38fb9d69d58c9a18a21d4d8caaa68bba02bec394dce340444"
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
