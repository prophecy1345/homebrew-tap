class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.103.0/termchat-gui-v0.103.0-aarch64-apple-darwin.tar.gz"
      sha256 "02c8f3b18b6ce13b472f0e8d360ca87778f122b831b350afef6f5547f2ed05ee"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.103.0/termchat-gui-v0.103.0-x86_64-apple-darwin.tar.gz"
      sha256 "a03526706a6a0e89acfe08e7d209304b6b09280fba7c5a1cc4b66911354330bb"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.103.0/termchat-gui-v0.103.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cefac2b0acf64172b7baaf618a376f712eaed02a7da8dfd0603b98d9108dbfcc"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.103.0/termchat-gui-v0.103.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ee5529d90ac0451adc0d5283711536f35aa0427ebbb4585c5abb522b084ae7a"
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
      pkgshare.install "LICENSE.Hack.txt", "OFL.PTSerif.txt"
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
