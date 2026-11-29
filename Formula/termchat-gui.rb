class TermchatGui < Formula
  desc "Private, end-to-end encrypted messenger: the desktop app"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.2/termchat-gui-v0.40.2-aarch64-apple-darwin.tar.gz"
      sha256 "c808dbfc4a7ae7bfbf9a538a5652086e22014af1cde938ca282eaf52ed3b0389"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.2/termchat-gui-v0.40.2-x86_64-apple-darwin.tar.gz"
      sha256 "a685e91451da29be5310e36d4380dd75f93be65977062f36ea4798a185919817"
    end
  end

  # glibc, not musl: the window needs the system's OpenGL and X11/Wayland.
  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.2/termchat-gui-v0.40.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f245b6293994665419ca1fe526a023ee1f09268764547a8dc096cc813da1a816"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.40.2/termchat-gui-v0.40.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3de90f98f9dce13bc863966600a3447fafb01e8e2567b86ed59cae3f3e3e5578"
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
