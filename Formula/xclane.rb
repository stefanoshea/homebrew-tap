class Xclane < Formula
  desc "Native Swift Xcode build coordinator with warm lanes and simulator pooling"
  homepage "https://github.com/stefanoshea/xclane"
  version "0.6.0"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/stefanoshea/xclane/releases/download/v#{version}/xclane-v#{version}-macos-arm64.tar.gz"
    sha256 "f292418a2935a544b997b182a6a65530fcc2b4789c8144592d36b90646d7dcdc"
  end

  on_intel do
    url "https://github.com/stefanoshea/xclane/archive/refs/tags/v#{version}.tar.gz"
    sha256 "d8fe295955fc26706dac7a34d489f03154ef99793bd135693baf101eef7e328a"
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
