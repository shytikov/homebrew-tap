class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"
  version "1.6.0"

  on_arm do
    url "https://github.com/shytikov/lagom/releases/download/v1.6.0/darwin-arm64.zip"
    sha256 "8510a1c04b50d681ace7bf0e694db06c99431d6844a66ac4cf46d37e2af6a5bb"
  end

  on_intel do
    url "https://github.com/shytikov/lagom/releases/download/v1.6.0/darwin-amd64.zip"
    sha256 "4620461295ed98a3eca90170bece3556d71328dad5a4f892df12cf3f9df8c7be"
  end

  on_linux do
    on_arm do
      url "https://github.com/shytikov/lagom/releases/download/v1.6.0/linux-arm64.zip"
      sha256 "3523557092111c8e352ab20af5f624cc57eb1df24d97fbccbdbabd0542f84701"
    end

    on_intel do
      url "https://github.com/shytikov/lagom/releases/download/v1.6.0/linux-amd64.zip"
      sha256 "816f73b69db56b8c0874b47623f094d3792dfba35fb187dea114d8db86f06ca1"
    end
  end

  def install
    bin.install "lagom"
  end
end
