class DevFlow < Formula
  desc "Lightweight engineering workflow for Claude Code and Codex CLI agents"
  homepage "https://github.com/daphnee-ovo/dev-flow"
  version "0.3.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v0.3.7/dow-v0.3.7-darwin-arm64.tar.gz"
      sha256 "639253618f82d9b0f7ae3c06dcd3146cff9968eb1af2de1393d086f046fbec9f"
    else
      odie "dev-flow Homebrew package currently provides macOS arm64 only."
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v0.3.7/dow-v0.3.7-linux-aarch64.tar.gz"
      sha256 "a402d42d9f613cd5ad5da5f75cf303084c047c35e62b3a13382988dc5269b265"
    else
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v0.3.7/dow-v0.3.7-linux-x86_64.tar.gz"
      sha256 "0c031b9e8ff6cd970048904cc649154f992f92cbe994be8c82ea650b078e75d8"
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
