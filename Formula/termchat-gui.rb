class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.3/termchat-gui-v0.58.3-aarch64-apple-darwin.tar.gz"
      sha256 "51edbd8d8b3e46b184b2f8b27108e9fd38075a6656741d2c9ffb516f89c0f107"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.3/termchat-gui-v0.58.3-x86_64-apple-darwin.tar.gz"
      sha256 "30cec9529dd719719370ccdc97afb39911e2bb2fa222081f290ae978d525452c"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.3/termchat-gui-v0.58.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f3ebc1246305a2e00e7bd306bb9b74880f3551729e75f86b6e63f707754b7b8b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.3/termchat-gui-v0.58.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60a917044bd9502701e8a43569b7a7cba307c8837ccddb5e376226113653f5a0"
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
