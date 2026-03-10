class Keyclaw < Formula
  desc "Local MITM proxy that keeps secrets out of LLM traffic"
  homepage "https://github.com/GuthL/KeyClaw"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/GuthL/KeyClaw/releases/download/v0.2.1/keyclaw-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "3346a1172611df104655f08379b143de0724265b047d604d400f7ce9dc3b9964"
    else
      url "https://github.com/GuthL/KeyClaw/releases/download/v0.2.1/keyclaw-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "2d409fb97614e7b41ac014e4d84d96e1ead76c8cbe8419237993e75671ad21ae"
    end
  end

  on_linux do
    url "https://github.com/GuthL/KeyClaw/releases/download/v0.2.1/keyclaw-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c2138aab1c823bc5c7943bf548423213dc77a155604482a821bec5c58c38d631"
  end

  def install
    bin.install "keyclaw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyclaw --version")
  end
end
