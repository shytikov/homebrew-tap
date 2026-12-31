class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.13.0/darwin-arm64.zip"
      sha256 "09557175f9eda40e758a23b84cf74fdba8bd61dbdadc4d8cbe13a0faf3dd7036"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.13.0/darwin-amd64.zip"
      sha256 "0cb7b72f868cc591f8a8d63e2d448ff46b8856fbb05840032b204834967e6ca4"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.13.0/linux-arm64.zip"
      sha256 "b335c414035f527cd87c0535069afb2a73bcc6f546acd20655877f6b9f98d16f"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.13.0/linux-amd64.zip"
      sha256 "6cc6bef25ce652b5b9ae6b61b569ed2d3bdd8bc97a1bd5d6c0bf82cfc627cac0"
    end
  end

  def install
    bin.install "lagom"
  end

  test do
    assert_match "Lagom EPUB reader", shell_output("#{bin}/lagom -help")
  end
end
