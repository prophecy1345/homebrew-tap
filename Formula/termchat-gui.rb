class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.99.0/termchat-gui-v0.99.0-aarch64-apple-darwin.tar.gz"
      sha256 "fddb67bc8c0f28d76f6a13d28046c15dee190500a10c684478035c238c36b7a3"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.99.0/termchat-gui-v0.99.0-x86_64-apple-darwin.tar.gz"
      sha256 "d9b4ad22ca59d78ee55388b4299d3266053a498fe881129a715f2694b067eace"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.99.0/termchat-gui-v0.99.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06eabe881ad75979d6997a32807f1b468a8c465d4e13ac6cb4db93e52503536c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.99.0/termchat-gui-v0.99.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5785cc104badbff87ef1c2a9d94d44db3e6a7dbc30274bbd3ab86cd7a9add84"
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
