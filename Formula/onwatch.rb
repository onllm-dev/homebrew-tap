class Onwatch < Formula
  desc "CLI tool for tracking AI API quotas across multiple providers"
  homepage "https://github.com/onllm-dev/onwatch"
  version "2.15.0"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.15.0/onwatch-darwin-arm64"
      sha256 "8d7051296d05cba421bb52216cc3cc5496eb3bf33eb302b0da54dd9d456d62c7"
    else
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.15.0/onwatch-darwin-amd64"
      sha256 "b4deb8e8423c6f0cbb78f28dcbfe8dfcaf01c292a59bb0dfde43db2b7162b92e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.15.0/onwatch-linux-arm64"
      sha256 "9a56472f22ed45e390bdd6a95c589d97b35f266ff9a99d030f67795954d3e5f2"
    else
      url "https://github.com/onllm-dev/onwatch/releases/download/v2.15.0/onwatch-linux-amd64"
      sha256 "6f7a2ec6a75970fdaf190e1e720ab414109537636b24549bba9d46c5dfb5ea81"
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
