# typed: false
# frozen_string_literal: true

# Homebrew formula for basekick, Basekick's CLI and MCP server.
#
# GENERATED FILE: rendered by Basekick-Labs/basekick-cli's publish workflow
# (render-formula.sh) from its basekick.rb.tmpl and the signed SHA256SUMS of
# release 0.1.5. Don't edit by hand: the next release replaces it.
#
# Install:  brew install basekick-labs/tap/basekick
class Basekick < Formula
  desc "Basekick's CLI and MCP server: a cloud your coding agent operates"
  homepage "https://basekick.ai"
  version "0.1.5"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.5/basekick_0.1.5_darwin_arm64.tar.gz"
      sha256 "f780cabe0e6cf8426c2e033b770f8749e07351626f2b5db25ac46bf5bca5f3ed"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.5/basekick_0.1.5_darwin_amd64.tar.gz"
      sha256 "ff0cbab65d4c812f269e61b8eb9cd0e92a9a3b7fecda958ca02047253ec33e7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.5/basekick_0.1.5_linux_arm64.tar.gz"
      sha256 "9066a3d55afa0707c5efa2a394c8a851d0161d9c832c0e91dae0df4b15540262"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.5/basekick_0.1.5_linux_amd64.tar.gz"
      sha256 "cbdb72c2ab2903484c756e4a07d625c64f50da23c10664c174826e92ff565327"
    end
  end

  def install
    bin.install "basekick"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/basekick --version")
  end
end
