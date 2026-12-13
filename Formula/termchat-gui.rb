class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.79.0/termchat-gui-v0.79.0-aarch64-apple-darwin.tar.gz"
      sha256 "bb19af479655872004bbdca25d3279207ce37888517bec0cf6090aa7b4c633a3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.79.0/termchat-gui-v0.79.0-x86_64-apple-darwin.tar.gz"
      sha256 "505e7c5feddc8cbc9c76b564d6529578d57cf321e6fb3bfd7219b1a0fa66c78e"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.79.0/termchat-gui-v0.79.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6d1a6d0819f07dec519c2ee02f6693032ba6a5a987c487e502f74accd3861f9"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.79.0/termchat-gui-v0.79.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd6490d767b08cf1f9dff8de59fd5ce55368cb54ed098e0faeaa18b554d2ed51"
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
