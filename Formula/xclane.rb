class Xclane < Formula
  desc "Native Swift Xcode build coordinator with warm slots and simulator pooling"
  homepage "https://github.com/stefanoshea/xclane"
  version "0.4.0"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/stefanoshea/xclane/releases/download/v#{version}/xclane-v#{version}-macos-arm64.tar.gz"
    sha256 "22e69f94b199d3044528172bce5b1f0ec0d01f50b9ddad373d20af9e7b9ed8b1"
  end

  on_intel do
    url "https://github.com/stefanoshea/xclane/archive/refs/tags/v#{version}.tar.gz"
    sha256 "5c7aafe5ebdca840a7e296047d7028c874769a90bbbe6d53bcddece8b9045bca"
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
