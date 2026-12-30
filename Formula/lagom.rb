class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.12.0/darwin-arm64.zip"
      sha256 "2add4d7560e4cea28260fa201ed78a62f868cbd35c9e860557461351cdea7387"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.12.0/darwin-amd64.zip"
      sha256 "389a9ed267c1c842c5bf3dba1f173bca75ddee501b2acb1f027dee6d1ee4767a"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.12.0/linux-arm64.zip"
      sha256 "a79e47bb38d51c0522c27acc483d96f62201cb3f39aa7af5a05eb693276ef80c"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.12.0/linux-amd64.zip"
      sha256 "30e316865386d1a9c5dd88c8d558699e505181e1b0fb5014191b40282a693afa"
    end
  end

  def install
    bin.install "lagom"
  end

  test do
    assert_match "Lagom EPUB reader", shell_output("#{bin}/lagom -help")
  end
end
