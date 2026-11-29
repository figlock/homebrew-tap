class Figlock < Formula
  desc "Headless, agent-aware password manager"
  homepage "https://figlock.com"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/figlock/figlock/releases/download/v0.6.0/figlock-0.6.0-universal-apple-darwin.tar.gz"
    sha256 "e9fd4e026095033fe6320b5ec94a8e8c3ee5fc7c5a78306641e25d622ffd7744"
  end

  on_linux do
    on_intel do
      url "https://github.com/figlock/figlock/releases/download/v0.6.0/figlock-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b89ea0e7464be64e28cbf16aebf7a05e8b90344616796cdaaf11e9d66b611299"
    end
    on_arm do
      url "https://github.com/figlock/figlock/releases/download/v0.6.0/figlock-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eab6ac0db39c4aa0aaddeddf1a59d32db560293884349b23f35373a58aa2752e"
    end
  end

  def install
    bin.install "figlock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/figlock --version")
  end
end
