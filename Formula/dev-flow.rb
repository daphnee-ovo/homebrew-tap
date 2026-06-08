class DevFlow < Formula
  desc "Lightweight engineering workflow for Claude Code and Codex CLI agents"
  homepage "https://github.com/daphnee-ovo/dev-flow"
  version "3.8.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v3.8.12/dow-v3.8.12-darwin-arm64.tar.gz"
      sha256 "d78294c7301833bcb6de19b2e416aef6512a04ac8e9afaa7b9f43d6404206460"
    else
      odie "dev-flow Homebrew package currently provides macOS arm64 only. Use the install script until a darwin-x86_64 release asset is available."
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v3.8.12/dow-v3.8.12-linux-aarch64.tar.gz"
      sha256 "d29bca5b2d02a05ee508644e8c4601f34ea2b410b7215e58b63ea16e431eb654"
    else
      url "https://github.com/daphnee-ovo/dev-flow/releases/download/v3.8.12/dow-v3.8.12-linux-x86_64.tar.gz"
      sha256 "c686e530e73645dc806312f326eef28bbc92bca291e28c8cdf357a386c8d68f2"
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
