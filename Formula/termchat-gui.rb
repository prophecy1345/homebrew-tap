class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.91.0/termchat-gui-v0.91.0-aarch64-apple-darwin.tar.gz"
      sha256 "66e8f4ab044f5b974341f05e64407c8543e1d14de743ed94452af9fe66800497"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.91.0/termchat-gui-v0.91.0-x86_64-apple-darwin.tar.gz"
      sha256 "03eaa1f42b8dcf0f751b23a6626d7abd880b84f673e49cb9f97a93ebb804ca9b"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.91.0/termchat-gui-v0.91.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e98010f4d3fa9188fc75b265e50a856f7dd9dd4edca6e4f69eb06db4da26705"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.91.0/termchat-gui-v0.91.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae7f684fbf9fc55632cc5f112cb3a79394873e888a2b7ebd5dd35eb20750c35d"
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
