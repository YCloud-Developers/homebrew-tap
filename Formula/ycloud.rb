# typed: strict
# frozen_string_literal: true

# YCloud Console CLI.
class Ycloud < Formula
  desc "Console-oriented YCloud CLI using browser grant authentication"
  homepage "https://www.ycloud.com"
  version "0.7.1"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-darwin-arm64/-/console-cli-darwin-arm64-0.7.1.tgz"
      sha256 "e389d2d619d31b7fda828e5f1b662890adea65273ef13ee68077b95c790ab051"
    end

    on_intel do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-darwin-x64/-/console-cli-darwin-x64-0.7.1.tgz"
      sha256 "4ad857d51c0f17c68056f3f2f7e9ce350886464a6d09702c2e190604711bd383"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-linux-arm64/-/console-cli-linux-arm64-0.7.1.tgz"
      sha256 "efd93754000840a21e3b8093f7e773d8d847f6a8ec0f6868f6e8703bfd61e28a"
    end

    on_intel do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-linux-x64/-/console-cli-linux-x64-0.7.1.tgz"
      sha256 "1356f6b5962447a708d34957d3655c9f01a53f2d7838b29c94cc8717d961c879"
    end
  end

  def install
    bin.install "bin/ycloud"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ycloud --version")
  end
end
