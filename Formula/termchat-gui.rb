class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.0/termchat-gui-v0.102.0-aarch64-apple-darwin.tar.gz"
      sha256 "b1ebcb5e697bab5f241faff8a61b252585cc98e4ef3354d05540c1f50785e785"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.0/termchat-gui-v0.102.0-x86_64-apple-darwin.tar.gz"
      sha256 "211ddd633fcbf48e92058327fd3467de634374b574dabb2825636c0ef30ea0ae"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.0/termchat-gui-v0.102.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c44f4e333ae6bbc953d5d7f3d57cb3499d5b9e6860a85d7b447408c44f5b2f61"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.102.0/termchat-gui-v0.102.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d914c5212f5dd15923e37030d1df9415a47af961c676609ce244f4eca77474f4"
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
