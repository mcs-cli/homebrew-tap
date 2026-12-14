class Mcs < Formula
  desc "Configure Claude Code with MCP servers, plugins, skills, and hooks"
  homepage "https://github.com/mcs-cli/mcs"
  url "https://github.com/mcs-cli/mcs/releases/download/2026.12.14/mcs-2026.12.14-macos-universal.tar.gz"
  sha256 "92ef2336732e5ece7b1fc2a76309dbfb6d1a52cd1eecefd312748d4f5defc5df"
  version "2026.12.14"
  license "MIT"

  def install
    libexec.install "mcs"
    bin.install_symlink libexec/"mcs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcs --version")
  end
end
