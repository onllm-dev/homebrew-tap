class Onwatch < Formula
  desc "CLI tool for tracking AI API quotas across multiple providers"
  homepage "https://github.com/onllm-dev/onwatch"
  version "2.14.18"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.18/onwatch-darwin-arm64"
      sha256 "91e57e4706ae0e5e822b0983234c5a6b612fdc16a72c8f7b5d4090ce43cc07a3"
    else
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.18/onwatch-darwin-amd64"
      sha256 "8f8f7dd4872f897df472286c098a48bfb51ca1f94ab63576b3cab09f0965dbcb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.18/onwatch-linux-arm64"
      sha256 "889ceecc95fd87dc118a824da00da3aeabe1e15912f33b65dd002673dab3386b"
    else
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.18/onwatch-linux-amd64"
      sha256 "f2e1809ba50d2f2dd3076722da12697cf5721cc9174ac38f23b707adfc2041a0"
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
