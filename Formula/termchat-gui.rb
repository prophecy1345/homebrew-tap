class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.0/termchat-gui-v0.71.0-aarch64-apple-darwin.tar.gz"
      sha256 "7e71f5faaf61b6379d8f39edb7eef3d9abed0eb007492b6e83b14606d986794d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.0/termchat-gui-v0.71.0-x86_64-apple-darwin.tar.gz"
      sha256 "06b3399ce537d18b14f9cbd6073db8938bdf3bcc2d621ad6c88563f6e0d5cfc6"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.0/termchat-gui-v0.71.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb401cf83ce6b28d289ad3b9acf356592bcd4ad392890ea028c92c8c497cf4ea"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.71.0/termchat-gui-v0.71.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb0730f8f061073c69f60b9c16fc60b9bca143b6d67047818e9dc630670d9e7f"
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
