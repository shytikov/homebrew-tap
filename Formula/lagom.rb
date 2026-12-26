class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"
  version "1.1.0"

  on_arm do
    url "https://github.com/shytikov/lagom/releases/download/v1.1.0/darwin-arm64.zip"
    sha256 "9be8113225e0505ab1a28f98ff5e39ad8b48975ae6bd0dee6c127eb0c7793f8f"
  end

  on_intel do
    url "https://github.com/shytikov/lagom/releases/download/v1.1.0/darwin-amd64.zip"
    sha256 "a24622525756ca545245dba840bac93f89e782af58c764ec6413184bc77df1b5"
  end

  on_linux do
    on_arm do
      url "https://github.com/shytikov/lagom/releases/download/v1.1.0/linux-arm64.zip"
      sha256 "4e5252c9483fa0c0ed0633f6309e0cc3672468ae2bfb52290d702255dd54d668"
    end

    on_intel do
      url "https://github.com/shytikov/lagom/releases/download/v1.1.0/linux-amd64.zip"
      sha256 "ba283a7e5def804b259bb54e4dd4f57f6304e8cc66ed2a18de87b7f249714280"
    end
  end

  def install
    bin.install "lagom"
  end
end
