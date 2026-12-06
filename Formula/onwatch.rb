class Onwatch < Formula
  desc "CLI tool for tracking AI API quotas across multiple providers"
  homepage "https://github.com/onllm-dev/onwatch"
  version "2.14.19"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.19/onwatch-darwin-arm64"
      sha256 "e5f9b5315906e4c2dbd77ecf47820fbfb601c59c70c2cc152f2a0a7abcb28289"
    else
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.19/onwatch-darwin-amd64"
      sha256 "35c574c84166463807ff01ede911cb593b2db4273529386066b0a2f46ed1c3b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.19/onwatch-linux-arm64"
      sha256 "763a91b74b1b21902ba2aa69b03f75944d1801ea5d53f5890025600e9bb2a187"
    else
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.14.19/onwatch-linux-amd64"
      sha256 "a2241e484eda088729b83eea63b3d5184838475fe344a437e5e87b9d1e619ae2"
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
