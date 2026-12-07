class Termchat < Formula
  desc "Private, text-only, end-to-end encrypted messenger for the terminal"
  homepage "https://github.com/prophecy1345/termchat"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.0/termchat-v0.63.0-aarch64-apple-darwin.tar.gz"
      sha256 "b14633c049095df4c945d8fe062774605baf8de54b92348db82da44a3ce67ef5"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.0/termchat-v0.63.0-x86_64-apple-darwin.tar.gz"
      sha256 "71e09d6cac480ac55493cff5807497ce62fbd0d5fd7e3be376087f6ded68bbb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.0/termchat-v0.63.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "db5e0d8f4dbe970b44acaedc8ed98b86984540d6edf49b9451ae8934fea8256d"
    end
    on_intel do
      url "https://github.com/prophecy1345/termchat/releases/download/v0.63.0/termchat-v0.63.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ddd5b60e39cb67471935d8c633080131810712ba28109a53a228d689f123f1ed"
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
