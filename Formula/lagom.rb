class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"
  version "1.3.0"

  on_arm do
    url "https://github.com/shytikov/lagom/releases/download/v1.3.0/darwin-arm64.zip"
    sha256 "09ede710072cfed913885f41fb6e5eea84b4a4c20baca3f7a2e9b37bd63bd20f"
  end

  on_intel do
    url "https://github.com/shytikov/lagom/releases/download/v1.3.0/darwin-amd64.zip"
    sha256 "d206742759dccbf02c93fd7c9f5d9695fad22a1f1909e8e74ce864bf95f3b2d0"
  end

  on_linux do
    on_arm do
      url "https://github.com/shytikov/lagom/releases/download/v1.3.0/linux-arm64.zip"
      sha256 "238020bfcc7935f43e9fe7ffd67141e34db116f644213a9f7afd239ffae1d8e0"
    end

    on_intel do
      url "https://github.com/shytikov/lagom/releases/download/v1.3.0/linux-amd64.zip"
      sha256 "5446cbd957abb3bc0d1034f6653c6604cd0912a367148dbdb233e5be8d5f1c63"
    end
  end

  def install
    bin.install "lagom"
  end
end
