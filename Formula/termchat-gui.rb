class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.51.0/termchat-gui-v0.51.0-aarch64-apple-darwin.tar.gz"
      sha256 "a0acb43b6a1f5e4fd584fbbf7d04c87e796663066033c948aa512ab4560029b3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.51.0/termchat-gui-v0.51.0-x86_64-apple-darwin.tar.gz"
      sha256 "3ba70a50cb7b948460a2b0e6a625c2c8b46c8767af7cdc71454186fb0137dc24"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.51.0/termchat-gui-v0.51.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24733c7cd9bcdc29b7c7582aa3001e40f9f0dccabf35c28f46a570cd13234587"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.51.0/termchat-gui-v0.51.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4dd2df3886c213f15c8d3a8fef7137b173031535c1e14fc51cf7b8e1363e62bd"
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
