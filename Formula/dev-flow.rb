class DevFlow < Formula
  desc "Lightweight engineering workflow for Claude Code and Codex CLI agents"
  homepage "https://github.com/daphnee-ovo/dev-flow"
  version "0.3.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v0.3.9/dow-v0.3.9-darwin-arm64.tar.gz"
      sha256 "0a17f9fe72caea1862587a266a83d80a616b4a74d58764435c62bdec1e438770"
    else
      odie "dev-flow Homebrew package currently provides macOS arm64 only."
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v0.3.9/dow-v0.3.9-linux-aarch64.tar.gz"
      sha256 "8025846dcdea364c2afde3e6509f313e11cf11c9f914e0332e3fae7217b3f168"
    else
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v0.3.9/dow-v0.3.9-linux-x86_64.tar.gz"
      sha256 "f1100e8cd73cf82522a187592723b28a06fb05c68a34a9e264f8a89a9641ba77"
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
