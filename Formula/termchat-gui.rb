class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.1/termchat-gui-v0.83.1-aarch64-apple-darwin.tar.gz"
      sha256 "84a7e601f3377a8dc6ffbcd9d30c2f083f39163e70e84e9b4602d5bc18de28f9"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.1/termchat-gui-v0.83.1-x86_64-apple-darwin.tar.gz"
      sha256 "be14389daa43db6027ef625980f0d2e722712376effc76d4bbd828e4f8b657a6"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.1/termchat-gui-v0.83.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "104262b9faffc5b2d7deb48da8d2403eac712270b6ef9a06361b7b9ced9d9fec"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.83.1/termchat-gui-v0.83.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82b44ca74f92656d6d6efcdc7e45c4413dce7c242bcb46841c6760ed1ba44b8a"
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
