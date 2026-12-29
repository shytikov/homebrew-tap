class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.9.0/darwin-arm64.zip"
      sha256 "de2a7612bc03a9703790d7c39502c6ea2e9cc2802e9760024a8647facd6d4527"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.9.0/darwin-amd64.zip"
      sha256 "5da5a2a8ec591ad10e257893bfde8d6d37edffec4877bd09ef09e445ef8804a0"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.9.0/linux-arm64.zip"
      sha256 "2edca5b01f7e91ede7d1d4aa0e3e1af29de6e0013f2db1472221c80c037d6f49"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.9.0/linux-amd64.zip"
      sha256 "10277e2c22f5030e8aed41d1c27aa10cfb4a3892958cb859ddd0135b0604e652"
    end
  end

  def install
    bin.install "lagom"
  end

  test do
    assert_match "Lagom EPUB reader", shell_output("#{bin}/lagom -help")
  end
end
