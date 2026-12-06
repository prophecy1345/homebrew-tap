class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.4/termchat-v0.58.4-aarch64-apple-darwin.tar.gz"
      sha256 "79d378055c6d4890a080f56e66abf6e5a88dd9ddc0d836c28944372c1b44eb2c"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.4/termchat-v0.58.4-x86_64-apple-darwin.tar.gz"
      sha256 "21d614b2b1018b5c82b9f197c890ded530eb468427e056e8843f78f556e83afc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.4/termchat-v0.58.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "738a58fd43e3d406f842d82e069aee08f7647bf6deae68740e47d67306f45400"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.58.4/termchat-v0.58.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dbac4f98ed752d80ade4bfafa3bb5d83ed743dc5bb079f6dbc2f6f2bbbc1f6b2"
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
