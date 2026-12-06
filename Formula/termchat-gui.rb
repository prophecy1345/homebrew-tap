class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.4/termchat-gui-v0.58.4-aarch64-apple-darwin.tar.gz"
      sha256 "8e92d29d52106239307a7461c886bc425c540ac35e1bb6535270f162859dcc49"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.4/termchat-gui-v0.58.4-x86_64-apple-darwin.tar.gz"
      sha256 "71604e507d16145f7b3f6815f6cbb997e054af1d744e31664e4d6eaeee51e116"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.4/termchat-gui-v0.58.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a95a9eb450a18a2cdc83a5b51ba6334f5ee5bf77fd7554a7764b9cd572bda50"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.4/termchat-gui-v0.58.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f39408f37ad96799cb05414e9720bfa402e4bfd1efa12016ecde292ddcdb3305"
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
