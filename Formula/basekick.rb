# typed: false
# frozen_string_literal: true

# Homebrew formula for basekick, Basekick's CLI and MCP server.
#
# GENERATED FILE: rendered by Basekick-Labs/basekick-cli's publish workflow
# (render-formula.sh) from its basekick.rb.tmpl and the signed SHA256SUMS of
# release 0.1.4. Don't edit by hand: the next release replaces it.
#
# Install:  brew install basekick-labs/tap/basekick
class Basekick < Formula
  desc "Basekick's CLI and MCP server: a cloud your coding agent operates"
  homepage "https://basekick.ai"
  version "0.1.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.4/basekick_0.1.4_darwin_arm64.tar.gz"
      sha256 "c1ad1dcad9474a7da808fd08e3f5951d3b73186931453bfbc40eddf86cee47e8"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.4/basekick_0.1.4_darwin_amd64.tar.gz"
      sha256 "c926e0dec2b0ee8304beeb1d22ac1ecac4514fe4054ce903700e71b3a2b9dfe4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.4/basekick_0.1.4_linux_arm64.tar.gz"
      sha256 "16309f724875ea0c183dec8855a655a2e9e58bcfb3c2b80af93bee73115207a0"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.4/basekick_0.1.4_linux_amd64.tar.gz"
      sha256 "46bc597df9e190435b475e3e1ec4fba8e05e3bed28425aa83c59e18cba55d92e"
    end
  end

  def install
    bin.install "basekick"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/basekick --version")
  end
end
