class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.1/termchat-gui-v0.74.1-aarch64-apple-darwin.tar.gz"
      sha256 "2cb1cd23c273f0135e26ae72400504b4175b7e7b5997adc7e52d81a80ba31bc3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.1/termchat-gui-v0.74.1-x86_64-apple-darwin.tar.gz"
      sha256 "48fbc9651270a9169c642f7dca1d5567c1d75ccb5b2cf652938ba853193d2bbf"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.1/termchat-gui-v0.74.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3fde73ab5e273eeb39d1ba50cdc27e153c55f152a46dc36d22b9592e093eb7f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.74.1/termchat-gui-v0.74.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "039f8595b5dc58403664b6d12139778f8585ff8d43d3c083f8fbd0f6c6bc325d"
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
