class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.56.0/termchat-gui-v0.56.0-aarch64-apple-darwin.tar.gz"
      sha256 "e3ec1d4cde9ebe635113433bfd54f92b0a8a1d6bf0ffcb837f860b22af9ee4c2"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.56.0/termchat-gui-v0.56.0-x86_64-apple-darwin.tar.gz"
      sha256 "c2e5fe4d31476395b7ea298f90f383cf86165b1703f6220e42d01fcca51d6a28"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.56.0/termchat-gui-v0.56.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8c8fde0a7d724d43c17dd39621fcd9145197a205f08cd33a066114920ee1d82"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.56.0/termchat-gui-v0.56.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c10e6b3ded4dd7024876b6e1205e99696b2005683ab7a212d969ca03b7f2552"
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
