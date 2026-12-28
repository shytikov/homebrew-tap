class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"
  version "1.7.0"

  on_arm do
    url "https://github.com/shytikov/lagom/releases/download/v1.7.0/darwin-arm64.zip"
    sha256 "25c8c5f879bfbb6ffb55d1b5b33bc38c9ad46294cf29db51b635acada77c739c"
  end

  on_intel do
    url "https://github.com/shytikov/lagom/releases/download/v1.7.0/darwin-amd64.zip"
    sha256 "40eb04e993527f0ba1f3da94f2926f06a8ebd27a4e46b4636777b78ae4c12763"
  end

  on_linux do
    on_arm do
      url "https://github.com/shytikov/lagom/releases/download/v1.7.0/linux-arm64.zip"
      sha256 "dce5fc84b343b79eed846abc216db5aa052ef6523d3c033d40c7b51865165801"
    end

    on_intel do
      url "https://github.com/shytikov/lagom/releases/download/v1.7.0/linux-amd64.zip"
      sha256 "714d283bf835fada6b0b12d741eed0ee6126fb46fba9781079bdacf943c67105"
    end
  end

  def install
    bin.install "lagom"
  end
end
