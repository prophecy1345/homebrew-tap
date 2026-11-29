class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.3/termchat-gui-v0.40.3-aarch64-apple-darwin.tar.gz"
      sha256 "929c0e5f6dffc15b96caa1c37cb88b02a3a9715f841e0c5b86a6d3d7f6e581d3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.3/termchat-gui-v0.40.3-x86_64-apple-darwin.tar.gz"
      sha256 "cf454c11ddedba753fcf1732ea088014978e3fb5c5f83dd71aadb5c6160495bb"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.3/termchat-gui-v0.40.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92df9520ebc64e60bc23463cb68997c1a46cf6f2dbcb87a546c1531c9aba0a22"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.3/termchat-gui-v0.40.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f35d586b2eb8a194707f86416afe64c76729efc55ddd2412eefcb8e90cc76cdf"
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
