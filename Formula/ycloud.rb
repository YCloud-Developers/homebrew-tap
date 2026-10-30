# typed: strict
# frozen_string_literal: true

# YCloud Console CLI.
class Ycloud < Formula
  desc "Console-oriented YCloud CLI using browser grant authentication"
  homepage "https://www.ycloud.com"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-darwin-arm64/-/console-cli-darwin-arm64-0.5.0.tgz"
      sha256 "eb52c241a637328a66a3cfec462f4a0123b62649282e969fa016cb97fa2c2fc2"
    end

    on_intel do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-darwin-x64/-/console-cli-darwin-x64-0.5.0.tgz"
      sha256 "71dc50b7f50ccec8e7a1e36ed8d01b7c88c64120cd0883566d4f4d9b3f181830"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-linux-arm64/-/console-cli-linux-arm64-0.5.0.tgz"
      sha256 "ea0dfd40161ca48efb5d93803e15f721616e338b4da0d486bbe39b3851b0e18f"
    end

    on_intel do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-linux-x64/-/console-cli-linux-x64-0.5.0.tgz"
      sha256 "1ec6bbbba6fad23ee4346c69a9e7dd834ba7a64b1d92b21fb1a37eca47c66f68"
    end
  end

  def install
    bin.install "bin/ycloud"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ycloud --version")
  end
end
