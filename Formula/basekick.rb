# typed: false
# frozen_string_literal: true

# Homebrew formula for basekick, Basekick's CLI and MCP server.
#
# GENERATED FILE: rendered by Basekick-Labs/basekick-cli's publish workflow
# (render-formula.sh) from its basekick.rb.tmpl and the signed SHA256SUMS of
# release 0.1.3. Don't edit by hand: the next release replaces it.
#
# Install:  brew install basekick-labs/tap/basekick
class Basekick < Formula
  desc "Basekick's CLI and MCP server: a cloud your coding agent operates"
  homepage "https://basekick.ai"
  version "0.1.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.3/basekick_0.1.3_darwin_arm64.tar.gz"
      sha256 "680bf17c0e891dcd62f586efe7bd4757a9a39e80012ee87993d390459b808196"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.3/basekick_0.1.3_darwin_amd64.tar.gz"
      sha256 "970fc688f679190c4453c2348d1dcb6895ab86e756c4972db60d9891fd8a46fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.3/basekick_0.1.3_linux_arm64.tar.gz"
      sha256 "0cad7b5024d599177a715e5062722cc91e0389ff52d6182a5b4ce9b2445f94f3"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.3/basekick_0.1.3_linux_amd64.tar.gz"
      sha256 "b170b4017f337c829ef11ca7fe6054e6f3a1a7d2ee0bb7f5aba0203b4fe1e04d"
    end
  end

  def install
    bin.install "basekick"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/basekick --version")
  end
end
