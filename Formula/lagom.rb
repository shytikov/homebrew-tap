class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.10.2/darwin-arm64.zip"
      sha256 "dc0aabb5b905fdb664405460201d1f2e2619c1370d624c374c953ee31194c175"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.10.2/darwin-amd64.zip"
      sha256 "e1b28c35946291a73ba430c2503f1473e3f32014a14d152c96766d51de3433f4"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.10.2/linux-arm64.zip"
      sha256 "b81c4032538fd15649894edfdb885a62cc75ad9a16d09dca677f7075c6dfc877"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.10.2/linux-amd64.zip"
      sha256 "f4ee48790c0624ec53427e29db1c44d76f6d41dc2d064ee78a6e7b1d4a17aa76"
    end
  end

  def install
    bin.install "lagom"
  end

  test do
    assert_match "Lagom EPUB reader", shell_output("#{bin}/lagom -help")
  end
end
