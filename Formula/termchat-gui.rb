class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.0/termchat-gui-v0.55.0-aarch64-apple-darwin.tar.gz"
      sha256 "95451085132145a37aec2a574e50a6e0d83924f5ccaf42c211c4c1be30c27fa7"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.0/termchat-gui-v0.55.0-x86_64-apple-darwin.tar.gz"
      sha256 "d3e0f42f44ab84a96a2a08b5884a77bb66b3ef27c599adbf9c2ebd9695ce665c"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.0/termchat-gui-v0.55.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad9f8ec48a719adb14a65748f750a641760aa22fb836cf579b99bc3e3665f237"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.55.0/termchat-gui-v0.55.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e4c022da8bd5414ed41033b27dbf324e7afa795baff0c3f8db21513b1fd06d6"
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
