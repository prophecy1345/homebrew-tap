class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.1/termchat-gui-v0.81.1-aarch64-apple-darwin.tar.gz"
      sha256 "337c99208b969f7b2b0c397cdf9c44249cfeb50cfd7cb69abed4fb063c51ddbf"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.1/termchat-gui-v0.81.1-x86_64-apple-darwin.tar.gz"
      sha256 "e2a98e3f4fb3d1dd03b36d517135cba0ecfd539f12e0055ad8aa978bb7ddb8ff"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.1/termchat-gui-v0.81.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e940f25889ca7fc9b55918fe16ca0eae3e2251d5b9525607cabdd2a137ea7adb"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.81.1/termchat-gui-v0.81.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04cc63b2f6e233f07f10ff6cc7b6c9255030dab7860dc0fe76d2a84560c4a55b"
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
