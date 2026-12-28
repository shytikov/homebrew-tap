class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"
  version "1.6.1"

  on_arm do
    url "https://github.com/shytikov/lagom/releases/download/v1.6.1/darwin-arm64.zip"
    sha256 "52d1d24c13c7d655bdecdb949c78dd76140ee2e6abae1f9ee68461c78ce8c927"
  end

  on_intel do
    url "https://github.com/shytikov/lagom/releases/download/v1.6.1/darwin-amd64.zip"
    sha256 "09a8bf4bd9ca2cba9c97566e40ed1dee436256ff9d6d416f910fc65889d3f80f"
  end

  on_linux do
    on_arm do
      url "https://github.com/shytikov/lagom/releases/download/v1.6.1/linux-arm64.zip"
      sha256 "bb0bc675d611600c83707784efd8167cbef2c504e234ef040e4e6d5cdcbc0482"
    end

    on_intel do
      url "https://github.com/shytikov/lagom/releases/download/v1.6.1/linux-amd64.zip"
      sha256 "c920095c1418e4069b9fda51ae7478c8158bef4d610f41873bc04afe4704816b"
    end
  end

  def install
    bin.install "lagom"
  end
end
