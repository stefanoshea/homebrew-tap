class Xclane < Formula
  desc "Native Swift Xcode build coordinator with warm slots and simulator pooling"
  homepage "https://github.com/stefanoshea/xclane"
  version "0.5.0"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/stefanoshea/xclane/releases/download/v#{version}/xclane-v#{version}-macos-arm64.tar.gz"
    sha256 "11a8f535dd4547c62dc4139f27e7bd900138c83923d5e9c2f3c1ab4f1df4666a"
  end

  on_intel do
    url "https://github.com/stefanoshea/xclane/archive/refs/tags/v#{version}.tar.gz"
    sha256 "5378745ab8b2cfae9438a07a0edd202b07d7e5b9f74321916fc1c172feb039bb"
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
