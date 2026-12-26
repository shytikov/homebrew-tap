class LagomAT10 < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"
  version "1.0.0"

  on_arm do
    url "https://github.com/shytikov/lagom/releases/download/v1.0.0/darwin-arm64.zip"
    sha256 "626b3a520d61ffb9d535e4c67da1fe04c4a90f1f28b0fbc376a00c80919964f9"
  end

  on_intel do
    url "https://github.com/shytikov/lagom/releases/download/v1.0.0/darwin-amd64.zip"
    sha256 "7db2e40d708396e1256eda5da35347aed8555c9d75cf6ba0b819c94f6e127f87"
  end

  on_linux do
    on_arm do
      url "https://github.com/shytikov/lagom/releases/download/v1.0.0/linux-arm64.zip"
      sha256 "d3703802f8e4bd16257f069817026b4298e6ca712f49acf5de73c4bb836fad52"
    end

    on_intel do
      url "https://github.com/shytikov/lagom/releases/download/v1.0.0/linux-amd64.zip"
      sha256 "512f798d1216dfc0c355b22904cceccbfe471950a5bb1547ffdf6c71e040f74b"
    end
  end

  def install
    bin.install "lagom"
  end
end
