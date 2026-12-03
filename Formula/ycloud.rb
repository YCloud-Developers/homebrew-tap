# typed: strict
# frozen_string_literal: true

# YCloud Console CLI.
class Ycloud < Formula
  desc "Console-oriented YCloud CLI using browser grant authentication"
  homepage "https://www.ycloud.com"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-darwin-arm64/-/console-cli-darwin-arm64-0.7.0.tgz"
      sha256 "e76274e14c97a2f80227de1483e915f040af8f77eac62a90884fcfcc280aa8d0"
    end

    on_intel do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-darwin-x64/-/console-cli-darwin-x64-0.7.0.tgz"
      sha256 "01afaa7c80b4ac46544e88f84753bad5f226b5c6717d43e0279a11915d913cc8"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-linux-arm64/-/console-cli-linux-arm64-0.7.0.tgz"
      sha256 "5123b4511d24793c714a3ab3c8814384b4ebecfb6a52c74050eadd648cfb8d85"
    end

    on_intel do
      url "https://registry.npmjs.org/@ycloud-ai/console-cli-linux-x64/-/console-cli-linux-x64-0.7.0.tgz"
      sha256 "3fe6626bcf91d180819de93cbbccb79c5450835f79d4feecff6eca13f23ed2e5"
    end
  end

  def install
    bin.install "bin/ycloud"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ycloud --version")
  end
end
