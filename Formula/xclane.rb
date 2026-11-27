class Xclane < Formula
  desc "Native Swift Xcode build coordinator with warm slots and simulator pooling"
  homepage "https://github.com/stefanoshea/xclane"
  version "0.2.3"
  license "MIT"

  depends_on :macos
  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/stefanoshea/xclane/releases/download/v#{version}/xclane-v#{version}-macos-arm64.tar.gz"
    sha256 "84adbf2dfc448b3226c3974959aa47e5a54f0c7742277668c9ee26ab7a9af549"
  end

  on_intel do
    url "https://github.com/stefanoshea/xclane/archive/refs/tags/v#{version}.tar.gz"
    sha256 "4e421b36dbfcfc67035b06c49a57b7f77e939c0c27b83261e325aa4af4c505c6"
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
