class Mcs < Formula
  desc "Configure Claude Code with MCP servers, plugins, skills, and hooks"
  homepage "https://github.com/mcs-cli/mcs"
  url "https://github.com/mcs-cli/mcs/releases/download/2026.11.27/mcs-2026.11.27-macos-universal.tar.gz"
  sha256 "9f1c413f142598ced87acacb80fabfaa38636ce6b3d05528158c6c2bcf872081"
  version "2026.11.27"
  license "MIT"

  def install
    libexec.install "mcs"
    bin.install_symlink libexec/"mcs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcs --version")
  end
end
