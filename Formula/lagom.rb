class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.10.0/darwin-arm64.zip"
      sha256 "15293207f8d347918a251fa7e45d02bacb042ff83d4619f91969a04b8e85cc15"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.10.0/darwin-amd64.zip"
      sha256 "92c8a3de96c76d79c209893ae65184ccaaad251f4c630ce21a9176ed9636b43f"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.10.0/linux-arm64.zip"
      sha256 "25cbde8edd0b5970e542cc1da0f2a5265102b6c1cb688c383aceade4c8c62e04"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.10.0/linux-amd64.zip"
      sha256 "f85680f1e6b7f554eb5795158cdaa90759ddecb7b35880411d7b4864d4805dc9"
    end
  end

  def install
    bin.install "lagom"
  end

  test do
    assert_match "Lagom EPUB reader", shell_output("#{bin}/lagom -help")
  end
end
