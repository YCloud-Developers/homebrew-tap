# typed: strict
# frozen_string_literal: true

# YCloud Console CLI.
class Ycloud < Formula
  desc "Console-oriented YCloud CLI using browser grant authentication"
  homepage "https://www.ycloud.com"
  version "0.6.1"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-darwin-arm64/-/console-cli-darwin-arm64-0.6.1.tgz"
      sha256 "175c3dac240408f9d880f8f36ed439397686ba93061ab007fd79a315bdfab682"
    end

    on_intel do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-darwin-x64/-/console-cli-darwin-x64-0.6.1.tgz"
      sha256 "1297d3c3f80834cb3510a1b533872b8f7762b5de91af981afa78d9f95099ab99"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-linux-arm64/-/console-cli-linux-arm64-0.6.1.tgz"
      sha256 "99ec41ffcfadce1e4e792ab69066757933398f1d07dbf8f870559fbf87f15796"
    end

    on_intel do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-linux-x64/-/console-cli-linux-x64-0.6.1.tgz"
      sha256 "946ed91be53d9235149a99780c33af05ed00dbb202b926027e54538873c956da"
    end
  end

  def install
    bin.install "bin/ycloud"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ycloud --version")
  end
end
