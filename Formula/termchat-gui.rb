class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.80.0/termchat-gui-v0.80.0-aarch64-apple-darwin.tar.gz"
      sha256 "188aefcae9c418227297c4000b88eb91eabe46b357729cbc3bca4abeb4b19a3f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.80.0/termchat-gui-v0.80.0-x86_64-apple-darwin.tar.gz"
      sha256 "56bd524785733ef178c88ddb5f18ebbd632613f571fe97a392149ab8ca1b28fa"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.80.0/termchat-gui-v0.80.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed3694bca25b082f58d9cce0fffe42fa819cb0ed06d1c389b3eaa918fd9bae05"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.80.0/termchat-gui-v0.80.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef950b9cd256642594f25e97c49b426447ccecc9d4b40026e23898b1cfde4062"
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
