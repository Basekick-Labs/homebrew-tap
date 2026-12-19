# typed: false
# frozen_string_literal: true

# Homebrew formula for basekick, Basekick's CLI and MCP server.
#
# GENERATED FILE: rendered by Basekick-Labs/basekick-cli's publish workflow
# (render-formula.sh) from its basekick.rb.tmpl and the signed SHA256SUMS of
# release 0.1.1. Don't edit by hand: the next release replaces it.
#
# Install:  brew install basekick-labs/tap/basekick
class Basekick < Formula
  desc "Basekick's CLI and MCP server: a cloud your coding agent operates"
  homepage "https://basekick.ai"
  version "0.1.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.1/basekick_0.1.1_darwin_arm64.tar.gz"
      sha256 "bba7909620f77050185a5124d8639131469433f85e1f4fe47d514d6e1d589f04"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.1/basekick_0.1.1_darwin_amd64.tar.gz"
      sha256 "b2f1ff6945adfb1845cae750476dbcf9e59bdf75825538ae8383f45c51c1aedf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.1/basekick_0.1.1_linux_arm64.tar.gz"
      sha256 "c6b11d10f7962d13b049c61343c1d696d1d303e239fb23d953338c21c9c0ae0f"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.1/basekick_0.1.1_linux_amd64.tar.gz"
      sha256 "9b6aaa12fd79ab7309bfbee601052f5ffbe1849c0c8c8186ccef04c1faa072fd"
    end
  end

  def install
    bin.install "basekick"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/basekick --version")
  end
end
