class Figlock < Formula
  desc "Headless, agent-aware password manager"
  homepage "https://figlock.com"
  version "0.7.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/figlock/figlock/releases/download/v0.7.0/figlock-0.7.0-universal-apple-darwin.tar.gz"
    sha256 "3f6c6ade7e383c974f5868df797657bb90b29661e6e88e6010f9390dd8ecafeb"
  end

  on_linux do
    on_intel do
      url "https://github.com/figlock/figlock/releases/download/v0.7.0/figlock-0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eee1e4c403883ac1158d55b50e1261bd985ca7f3f9aee49b8b221707f3ac3581"
    end
    on_arm do
      url "https://github.com/figlock/figlock/releases/download/v0.7.0/figlock-0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "84ae5bddda2d190c4361f5513ab9c8547344ca2a5dfff2ae6d7e7397f9a3d8e2"
    end
  end

  def install
    bin.install "figlock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/figlock --version")
  end
end
