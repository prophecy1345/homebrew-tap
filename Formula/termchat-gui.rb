class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.0/termchat-gui-v0.60.0-aarch64-apple-darwin.tar.gz"
      sha256 "1026e03efbcb038d28c1d6f115f540018d209a8edbe05c7b8b7e8f5f7495b018"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.0/termchat-gui-v0.60.0-x86_64-apple-darwin.tar.gz"
      sha256 "8869ad1a92282bdd0efed4b368be6152c4a3387787a472929589b4e01efde487"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.0/termchat-gui-v0.60.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b980cedca3538a26aa4d10653e63ad641e2ac75a4f96d458c92050f880f5c7d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.60.0/termchat-gui-v0.60.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d677751804df73d7dee330ee147e6dd11e97e5006183afaa57bbb9f605ffe78"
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
