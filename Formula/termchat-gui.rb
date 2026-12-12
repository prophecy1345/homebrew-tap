class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.73.0/termchat-gui-v0.73.0-aarch64-apple-darwin.tar.gz"
      sha256 "c0508a153a128b5d12d588d4bbc16efa19b4325a4a245c7e190a6ac14765bfe6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.73.0/termchat-gui-v0.73.0-x86_64-apple-darwin.tar.gz"
      sha256 "9502ab455d0db16f99c6e9b31a957861c9660cc5aace83ec9cdcc59e63b74542"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.73.0/termchat-gui-v0.73.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e746a7ea35691a53ffc822d703a03f83c31386224c9c90cbce3bcae92a7def96"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.73.0/termchat-gui-v0.73.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1812f89e723b7199ff7e29fede58777f9b42ef1d33a9ea7065303b21e8e06e8"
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
