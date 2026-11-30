class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.3/termchat-gui-v0.48.3-aarch64-apple-darwin.tar.gz"
      sha256 "a9995f0835067791cddaff2ba5eaa2d159de22793b36f85ecc054512b9af4bc6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.3/termchat-gui-v0.48.3-x86_64-apple-darwin.tar.gz"
      sha256 "1539a774486636edf2d483faaeed41e3d994c0c522b62b10eb584654b909e60c"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.3/termchat-gui-v0.48.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a3dd39d01eb4d3b6649d110996a3643b6f517cd302f0cfda95d7bd8393669ce"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.48.3/termchat-gui-v0.48.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "531241baf8c154eb290215db1301ec4d37c79459671f432abc1492cc6f6d3e39"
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
