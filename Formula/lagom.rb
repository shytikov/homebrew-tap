class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.11.0/darwin-arm64.zip"
      sha256 "573b34fbeccb859d66430d9004f6de7ca567cc63092a029ef21c38d75d62134c"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.11.0/darwin-amd64.zip"
      sha256 "940af616b8f0b1949c012b842211e4d90edb9d611374baad5a72a60fd1ed8b59"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.11.0/linux-arm64.zip"
      sha256 "9c81a0cee44d58c1ce61fcabe8356fb82bc9c09c0db8a4791a99b05518a26246"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.11.0/linux-amd64.zip"
      sha256 "a0fcf9d0dca42c240d074c3bc69343e4acde76c0bf72ff07a23d1598a684980e"
    end
  end

  def install
    bin.install "lagom"
  end

  test do
    assert_match "Lagom EPUB reader", shell_output("#{bin}/lagom -help")
  end
end
