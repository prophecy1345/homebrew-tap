class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.44.0/termchat-gui-v0.44.0-aarch64-apple-darwin.tar.gz"
      sha256 "0b58c4856c2b9922007c646d733e20bf772af9198ac3095d8b4a5bc5385364fc"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.44.0/termchat-gui-v0.44.0-x86_64-apple-darwin.tar.gz"
      sha256 "152db2383db0a95e01dd8d9da5f6d4d64a5596b0b49d1309639cc2876ed8e951"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.44.0/termchat-gui-v0.44.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f843ee8df87f4763a808fafcab45da779d6c883e2a3a8b9b98939d30d4d1dad3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.44.0/termchat-gui-v0.44.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b2f36ece6260ac03b59a6d23fe9957be2bca4df58f73005d47f3fe47c07b9ab"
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
