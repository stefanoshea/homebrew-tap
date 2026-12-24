class Xclane < Formula
  desc "Native Swift Xcode build coordinator with warm lanes and simulator pooling"
  homepage "https://github.com/stefanoshea/xclane"
  version "0.9.0"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/stefanoshea/xclane/releases/download/v#{version}/xclane-v#{version}-macos-arm64.tar.gz"
    sha256 "3009d574ff2cd849ed8e42790c89c64d134f2e0286abb6f5767c5a8e71a4d6c1"
  end

  on_intel do
    url "https://github.com/stefanoshea/xclane/archive/refs/tags/v#{version}.tar.gz"
    sha256 "7571e9534ed18debf4c32c7441d53f1e5663653fec38a11a1bc5888db3b70dc0"
  end

  def install
    if Hardware::CPU.intel?
      system "swift", "build", "--disable-sandbox", "-c", "release"
      bin.install ".build/release/xclane"
    else
      bin.install "xclane"
    end
    pkgshare.install "plugin" if File.directory?("plugin")
  end

  def caveats
    <<~EOS
      To configure MCP servers, skills, rules, and hooks for Antigravity, Claude Code, and Codex:
        xclane plugin install --client all
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xclane --version")
  end
end
