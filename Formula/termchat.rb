class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat.app"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.97.0/termchat-v0.97.0-aarch64-apple-darwin.tar.gz"
      sha256 "5902d09711f95ef0266e3d39a468a3227bf6df35cd4ccd190757626bc1d00729"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.97.0/termchat-v0.97.0-x86_64-apple-darwin.tar.gz"
      sha256 "5ff8d4e74949f40dbf448515f5ad82e5ab6e823ca47f481ace00611869cbdf44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.97.0/termchat-v0.97.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "274f45d4e4b4042edc2ed4d7cef53ca664aac55f80a7b773d0b613b22d52eb7f"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat.app/releases/download/v0.97.0/termchat-v0.97.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e8c4350ca4d925dafad8e94bd12b45972452b3f22f3903f7102fc4f4819489a"
    end
  end

  def install
    # lyrebird, for Tor bridges (ADR-015): termchat looks for it next to itself.
    bin.install "termchat", "lyrebird"
  end

  test do
    assert_match "termchat #{version}", shell_output("#{bin}/termchat --version")
  end
end
