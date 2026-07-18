class DevFlow < Formula
  desc "Lightweight engineering workflow for Claude Code and Codex CLI agents"
  homepage "https://github.com/daphnee-ovo/dev-flow"
  version "0.3.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v0.3.6/dow-v0.3.6-darwin-arm64.tar.gz"
      sha256 "6a8f54661a59c6991e233ac0b66abc37fc93bc7b4dca8b09aceb9bb61484f86f"
    else
      odie "dev-flow Homebrew package currently provides macOS arm64 only."
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v0.3.6/dow-v0.3.6-linux-aarch64.tar.gz"
      sha256 "91d475fbf60a67b135c35d0ec98d7cc1289e425a111ea2f8837a4ae6d1b257aa"
    else
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v0.3.6/dow-v0.3.6-linux-x86_64.tar.gz"
      sha256 "8251bd0afef33656e46b280d1cc57120c5457f0be2786f0ee9624d8547b4ab03"
    end
  end

  def install
    if (buildpath/"bin/dow").exist?
      bin.install "bin/dow" => "dow"
    else
      bin.install "dow"
    end
    pkgshare.install "bundle" if (buildpath/"bundle").directory?
  end

  test do
    assert_match "dow", shell_output("#{bin}/dow --version")
  end
end
