class Onwatch < Formula
  desc "CLI tool for tracking AI API quotas across multiple providers"
  homepage "https://github.com/onllm-dev/onwatch"
  version "2.14.17"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.17/onwatch-darwin-arm64"
      sha256 "9e4c86b291fcbf5e44366b74155bae1a61250af8ac2eeb35e9aed07a7fa9689d"
    else
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.17/onwatch-darwin-amd64"
      sha256 "ffbc63a718f87252f62e87b91d0a85228adc7447308ceb40890b0f82af304be7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.17/onwatch-linux-arm64"
      sha256 "dd5f5314d582db14fc8361b566e8f1c43cbb6631f5e75a36c9e353312beed91d"
    else
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.17/onwatch-linux-amd64"
      sha256 "31f4a952c51f71fb1d0743585bae9574c978e338026d77f8e757e2f8c7b51852"
    end
  end

  def install
    bin.install Dir["onwatch-*"].first => "onwatch"
  end

  def caveats
    <<~EOS
      To configure onWatch, run the interactive setup wizard:

        onwatch setup

      This will guide you through configuring API keys, dashboard
      credentials, and polling settings. Configuration is stored
      in ~/.onwatch/.env

      After setup, start onWatch with:

        onwatch
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onwatch --version")
  end
end
