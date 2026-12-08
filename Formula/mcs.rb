class Mcs < Formula
  desc "Configure Claude Code with MCP servers, plugins, skills, and hooks"
  homepage "https://github.com/mcs-cli/mcs"
  url "https://github.com/mcs-cli/mcs/releases/download/2026.12.8/mcs-2026.12.8-macos-universal.tar.gz"
  sha256 "c331343d0add7784e503726e0b5d5f0796b131e63c82ec89794b003d191cb408"
  version "2026.12.8"
  license "MIT"

  def install
    libexec.install "mcs"
    bin.install_symlink libexec/"mcs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcs --version")
  end
end
