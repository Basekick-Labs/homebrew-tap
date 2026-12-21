# typed: false
# frozen_string_literal: true

# Homebrew formula for basekick, Basekick's CLI and MCP server.
#
# GENERATED FILE: rendered by Basekick-Labs/basekick-cli's publish workflow
# (render-formula.sh) from its basekick.rb.tmpl and the signed SHA256SUMS of
# release 0.1.2. Don't edit by hand: the next release replaces it.
#
# Install:  brew install basekick-labs/tap/basekick
class Basekick < Formula
  desc "Basekick's CLI and MCP server: a cloud your coding agent operates"
  homepage "https://basekick.ai"
  version "0.1.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.2/basekick_0.1.2_darwin_arm64.tar.gz"
      sha256 "d305824a2e8ce4cda03cdf0ea52a36862265937e131c54d16181cbc1e38752d6"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.2/basekick_0.1.2_darwin_amd64.tar.gz"
      sha256 "16442de8a2eca7dba42c4b4826d7acfb025a6411c643639dde857c5d7d192f31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.2/basekick_0.1.2_linux_arm64.tar.gz"
      sha256 "35479db347e5d71266f9946ad765ab2f5296bba81d0713d8d1414a62fde628f0"
    end
    on_intel do
      url "https://github.com/Basekick-Labs/basekick-cli/releases/download/v0.1.2/basekick_0.1.2_linux_amd64.tar.gz"
      sha256 "6a10187f3d9a5ee7d6499691e5f346521f341012d9e5fa07e671c1ef0b7324b8"
    end
  end

  def install
    bin.install "basekick"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/basekick --version")
  end
end
