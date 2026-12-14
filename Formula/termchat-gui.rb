class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.1/termchat-gui-v0.84.1-aarch64-apple-darwin.tar.gz"
      sha256 "b81e083e8571f22b58edebe128753cb88eeded2d24dfd5086856e8776c138084"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.1/termchat-gui-v0.84.1-x86_64-apple-darwin.tar.gz"
      sha256 "57fe23e2252ba32d211c33048b7a30f17e8d3efebd256269b76e15793017a7bc"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.1/termchat-gui-v0.84.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "603a561ae43fab3eedcf8820e01037b31d1aa7faebdbf9afdfcd2263402289e6"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.1/termchat-gui-v0.84.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0481f1f87fbcc37b72e19aa8de9b8a476d7771dd21614c348cbc00f27b392714"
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
