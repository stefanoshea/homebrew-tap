class Xclane < Formula
  desc "Native Swift Xcode build coordinator with warm lanes and simulator pooling"
  homepage "https://github.com/stefanoshea/xclane"
  version "0.8.0"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/stefanoshea/xclane/releases/download/v#{version}/xclane-v#{version}-macos-arm64.tar.gz"
    sha256 "60b43d06173d25d2247e89cbfe84bd5cd60ed5d4135fe66fb2aa23a583e1319d"
  end

  on_intel do
    url "https://github.com/stefanoshea/xclane/archive/refs/tags/v#{version}.tar.gz"
    sha256 "535ff37a49148a2fb82cb7dea3b7bc6ac6658d98321a40fc96ec03e2fd2498c8"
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
