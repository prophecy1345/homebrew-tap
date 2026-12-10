class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.1/termchat-gui-v0.67.1-aarch64-apple-darwin.tar.gz"
      sha256 "5394d37be4d62f9e018263b010c8dcb3fe41292cef4339265fd5598b3e287400"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.1/termchat-gui-v0.67.1-x86_64-apple-darwin.tar.gz"
      sha256 "d1c8b219b9cce25ee65db8cc5e812f49cd95294905b6bb4a794081d541a5e8ba"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.1/termchat-gui-v0.67.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "117a37c06392e41e9fabfcc527dbfb87bd94f50c386cad55f60573402fa44bef"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.67.1/termchat-gui-v0.67.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0e999672b6b2b7b730f8c64c6ea118e1ceb6433b387bf0f7135003b91a9c27f"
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
