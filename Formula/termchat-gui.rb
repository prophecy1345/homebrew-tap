class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.0/termchat-gui-v0.84.0-aarch64-apple-darwin.tar.gz"
      sha256 "146d7cf61566428b7c80a097d9fd4170bf5e2b249396e359bcf93726caaebe72"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.0/termchat-gui-v0.84.0-x86_64-apple-darwin.tar.gz"
      sha256 "0785bdec308ea71419bec44f98143e05b0bad064ea999fd6e23787c60209be4d"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.0/termchat-gui-v0.84.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "72aac35dfecb2a24284059548cc6ab1104d9696bd16c8fb2af9f7164be2c79ad"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.84.0/termchat-gui-v0.84.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97ca13c12e46f7be4ba7cb6ea6e5e84b8e5d20b5293e22fc51ef8b4893306824"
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
