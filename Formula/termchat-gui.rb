class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.1/termchat-gui-v0.55.1-aarch64-apple-darwin.tar.gz"
      sha256 "e09708fd33453b37fc59de85ee1e1c836a8b743d8f54fa7f03ff7658cbb4ee10"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.1/termchat-gui-v0.55.1-x86_64-apple-darwin.tar.gz"
      sha256 "2ab4180123a33ca7777a6ba2dd584dda4fbc33f64f80555d1f22a535d0618e11"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.1/termchat-gui-v0.55.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31e6aaaccb04949dcae3b82b89ecdba1099bae8e7ff2e5634e93002cb5f6162e"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.1/termchat-gui-v0.55.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "75bddb8427e3aec4d26d1fd88b2f3db265dcd250dd15f2102a5d5a3ead706066"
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
