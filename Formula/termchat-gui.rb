class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.6/termchat-gui-v0.40.6-aarch64-apple-darwin.tar.gz"
      sha256 "b73beb58806819a6e030b6466372627ebf5388e2dcd31fff3d0212e2d5dc913a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.6/termchat-gui-v0.40.6-x86_64-apple-darwin.tar.gz"
      sha256 "34bfba2113b2bb525af51b13767393f6697ef9f5090ad2e3289bbed029a321e9"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.6/termchat-gui-v0.40.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4b6bfa8569849f24c5861c7a2f260fc34cdc5d30c439b1245aa1733dd9af005"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.6/termchat-gui-v0.40.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07b72378348e96d19c4a0b0e3949fb36f7692a1d0aba5b2c6f171c6566145e32"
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
