class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.14.0/darwin-arm64.zip"
      sha256 "d523c1bd900d5e2da7e7e4a6d7616da88a6a46f681a0c52781141bbd2a069c47"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.14.0/darwin-amd64.zip"
      sha256 "72a6d58c35a864b5bcf15935431a0b2921b21d84972e4367349eaed310663f22"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.14.0/linux-arm64.zip"
      sha256 "9a6ebddfc3aa1ebb801b0ee5c3fe7b42ef973dcddab5b5e6981af00fcd45f5c6"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.14.0/linux-amd64.zip"
      sha256 "ba9ba5d90c3258469f50252ce9aec574fa535d0c9b8ea3b6d05c3026ff5543ea"
    end
  end

  def install
    bin.install "lagom"
  end

  test do
    assert_match "Lagom EPUB reader", shell_output("#{bin}/lagom -help")
  end
end
