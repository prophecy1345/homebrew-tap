class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.4/termchat-gui-v0.87.4-aarch64-apple-darwin.tar.gz"
      sha256 "06228a32dd64490855ad25dc1ed2e3d70a5af08a3cf94a897200c7a589293e41"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.4/termchat-gui-v0.87.4-x86_64-apple-darwin.tar.gz"
      sha256 "3fa7e8362d63e7d263d60e21fc62f036cecad4a68c1e42233db5670f63eb2227"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.4/termchat-gui-v0.87.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "836f2be9840ebb0dc8fadf8f5a1d9a49a394b4be3d46d0da19665a782bc25204"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.87.4/termchat-gui-v0.87.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16248e40a40e915ecd9253d6234e0ee39ce4ad097ad62840103ac0ffddfbe7dc"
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
