# typed: strict
# frozen_string_literal: true

# YCloud Console CLI.
class Ycloud < Formula
  desc "Console-oriented YCloud CLI using browser grant authentication"
  homepage "https://www.ycloud.com"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-darwin-arm64/-/console-cli-darwin-arm64-0.6.0.tgz"
      sha256 "d39ad4cee72c5f8dfe25d7651703f5fc1bac4c34b69f47d3941d658915c129d2"
    end

    on_intel do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-darwin-x64/-/console-cli-darwin-x64-0.6.0.tgz"
      sha256 "844e7fc238b804785202cb511c7a3e9143c8c2925dd5e0f83f215990aad4c9a6"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-linux-arm64/-/console-cli-linux-arm64-0.6.0.tgz"
      sha256 "04e0dec390d4a77dbb6ea6801cd1599ca6af1e578797826050a04abd849fb6c7"
    end

    on_intel do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-linux-x64/-/console-cli-linux-x64-0.6.0.tgz"
      sha256 "d778b43feee65cc354ce4cbf7259573f9a8edab1b4db397f741d045ca256c88e"
    end
  end

  def install
    bin.install "bin/ycloud"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ycloud --version")
  end
end
