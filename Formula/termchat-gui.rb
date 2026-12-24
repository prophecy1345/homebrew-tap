class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.0/termchat-gui-v0.95.0-aarch64-apple-darwin.tar.gz"
      sha256 "511f343c1e0459fcad99a2c345c07b9d6ccacbbaee8358deacccbae4f9dd0a06"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.0/termchat-gui-v0.95.0-x86_64-apple-darwin.tar.gz"
      sha256 "d55a6fb4ca796dd02c7ce3d513ce904445dbc10740ae89a93d31825ddf985dbc"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.0/termchat-gui-v0.95.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "db60d609e4e19d301c95a44dbe0a2f63cec28b1cbed55a4a52c9bf0997ec13f0"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.95.0/termchat-gui-v0.95.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed021154a8d798db39602bff3e252b7f670b23f33dd639c1b9cb53e042b42af8"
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
