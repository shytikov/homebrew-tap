class Lagom < Formula
  desc "Terminal ebook reader"
  homepage "https://github.com/shytikov/lagom"
  version_scheme 1

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v2.2.0/darwin-arm64.zip"
      sha256 "275f5c24490206aa9ff38fa90b7c28b39008c9ed7f0ad02879f727c832e4a583"
    else
      url "https://github.com/shytikov/lagom/releases/download/v2.2.0/darwin-amd64.zip"
      sha256 "1553551153fbbc9badb9acd4189366cba2c6dd8fb61314b085b46a96d5f12a06"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v2.2.0/linux-arm64.zip"
      sha256 "4a1255756caee03f37fd2daf00c7be0154fb2bf6d3b6c573a99ceb697f3c0ce1"
    else
      url "https://github.com/shytikov/lagom/releases/download/v2.2.0/linux-amd64.zip"
      sha256 "33209f90b6256e41b2923c6d3023bf9e9d0139bd7d33c5547f1fa5db4c629ba9"
    end
  end

  def install
    bin.install "lagom"
  end

  test do
    assert_match "Lagom ebook reader", shell_output("#{bin}/lagom -help")
  end
end
