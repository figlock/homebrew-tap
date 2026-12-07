class Figlock < Formula
  desc "Headless, agent-aware password manager"
  homepage "https://figlock.com"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/figlock/figlock/releases/download/v0.8.0/figlock-0.8.0-universal-apple-darwin.tar.gz"
    sha256 "73a561f6d0d61e5b90ab94dc7c82bcb45f65660e4324839b12a3a33ee1e46587"
  end

  on_linux do
    on_intel do
      url "https://github.com/figlock/figlock/releases/download/v0.8.0/figlock-0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f2b1264fa3766f93281faa270d064af6ff12ac1237bfe5f7fbafee06be266c18"
    end
    on_arm do
      url "https://github.com/figlock/figlock/releases/download/v0.8.0/figlock-0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a86b93a0d09b1f8aca94783463bf5af0d10b08a3137fca9d8c5e35c2460b2a27"
    end
  end

  def install
    bin.install "figlock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/figlock --version")
  end
end
