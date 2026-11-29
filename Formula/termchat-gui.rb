class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.4/termchat-gui-v0.40.4-aarch64-apple-darwin.tar.gz"
      sha256 "e5ef9ac09f19e09bf1527e35c4979309e13bb394e2b4b6292a2547192298464f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.4/termchat-gui-v0.40.4-x86_64-apple-darwin.tar.gz"
      sha256 "58f95451cd6455d60c7ff27643a9476a722a3d532f307d69b113edbf49c0127c"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.4/termchat-gui-v0.40.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4481e6510002c3d1469ea4f527f553fa236feb5ad5867ff84f876d94401a5474"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.4/termchat-gui-v0.40.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6851894f5ca6789052bdd6d12ee627deac70f16149b9b7cc4f030b2bc0c22668"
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
