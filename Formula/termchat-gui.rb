class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.64.0/termchat-gui-v0.64.0-aarch64-apple-darwin.tar.gz"
      sha256 "a9be2ed977ab51945f59a54c5163aa7cfb5dccbee6998ff837efddd3cba365c2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.64.0/termchat-gui-v0.64.0-x86_64-apple-darwin.tar.gz"
      sha256 "2966c49ab7c7d2a36882cd9fc38e30f31f120395031447ae446714b479929081"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.64.0/termchat-gui-v0.64.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10ae05467de5d648ed98e30e67e03d00a272dafcd8e329164ac1fa6a3caad17a"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.64.0/termchat-gui-v0.64.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f37d8a064c69a01a2824fedfee9df6a5fc022089b9701a872c6cc481c0c88af"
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
