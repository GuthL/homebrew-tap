class Keyclaw < Formula
  desc "Local MITM proxy that keeps secrets out of LLM traffic"
  homepage "https://github.com/GuthL/KeyClaw"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/GuthL/KeyClaw/releases/download/v0.1.0/keyclaw-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "34fa4c0245122477d3162cbab05094e6311ebbf0f1675bd900d231d40e5f4bd6"
    else
      url "https://github.com/GuthL/KeyClaw/releases/download/v0.1.0/keyclaw-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "07858fd7e1150dbbe6a61302f2030a4a952fd65c655ef55709a7d124fa47325e"
    end
  end

  on_linux do
    url "https://github.com/GuthL/KeyClaw/releases/download/v0.1.0/keyclaw-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "065a3ad70460a4c7d9c72b15b66407116c94e36b2b5ab513f12ea99b66e53df3"
  end

  def install
    bin.install "keyclaw"
  end

  test do
    assert_match "keyclaw", shell_output("#{bin}/keyclaw --help")
  end
end
