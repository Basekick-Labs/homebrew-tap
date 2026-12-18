# typed: false
# frozen_string_literal: true

# Homebrew formula for basekick, Basekick's CLI and MCP server.
#
# GENERATED FILE: rendered by Basekick-Labs/basekick-cli's publish workflow
# (render-formula.sh) from its basekick.rb.tmpl and the signed SHA256SUMS of
# release 0.1.0. Don't edit by hand: the next release replaces it.
#
# Install:  brew install basekick-labs/tap/basekick
class Basekick < Formula
  desc "Basekick's CLI and MCP server: a cloud your coding agent operates"
  homepage "https://basekick.ai"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.0/basekick_0.1.0_darwin_arm64.tar.gz"
      sha256 "1e80a09446d6e16f412a0330147197977e032988295ff6c67c83cdaaa9d0a0a6"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.0/basekick_0.1.0_darwin_amd64.tar.gz"
      sha256 "210d38c64c509dc57c87f30cea6eaa520aa1d5cc039ffc874adf8a8292939545"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.0/basekick_0.1.0_linux_arm64.tar.gz"
      sha256 "c51d29ce512ec330a2b7888ac6a83562bdf27186cf1115b8a31d18d61f0bedc3"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.0/basekick_0.1.0_linux_amd64.tar.gz"
      sha256 "18df096974f4ac9a07475c8b38a55c32ac333ffd3a70b42c8e344b9619eebbd2"
    end
  end

  def install
    bin.install "basekick"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/basekick --version")
  end
end
