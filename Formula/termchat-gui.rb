class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.1/termchat-gui-v0.62.1-aarch64-apple-darwin.tar.gz"
      sha256 "6d9c7cfafc87a71a8391260dd912efafa9e3708754eebd69ee19ad291d26a01a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.1/termchat-gui-v0.62.1-x86_64-apple-darwin.tar.gz"
      sha256 "633b2b50ccaa5038cdb366b73bbc4152cce310163d5dd390efd496c9dedf52c4"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.1/termchat-gui-v0.62.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a625937136aa9b8a32d79f9d5f6e3a0d7eb55a76af0f885c991d771fc02fe77b"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.62.1/termchat-gui-v0.62.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "489f7b31453ba696ff072120574329fbf4525eab7dfadaa3e80b01408c8d496f"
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
