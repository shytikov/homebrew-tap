class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"
  version "1.4.0"

  on_arm do
    url "https://github.com/shytikov/lagom/releases/download/v1.4.0/darwin-arm64.zip"
    sha256 "e9f497e7d503eb120c5714f9dcdca07a190b69eae0e5c85137b705799a2ca2d9"
  end

  on_intel do
    url "https://github.com/shytikov/lagom/releases/download/v1.4.0/darwin-amd64.zip"
    sha256 "c56841e0b6d09cac60521341478378b0506acddc58b422c16cb55ab69dd72a34"
  end

  on_linux do
    on_arm do
      url "https://github.com/shytikov/lagom/releases/download/v1.4.0/linux-arm64.zip"
      sha256 "2d073931fd08a371069a416cc2f05d687ffd31a70ce5c24a31659502853b6e5a"
    end

    on_intel do
      url "https://github.com/shytikov/lagom/releases/download/v1.4.0/linux-amd64.zip"
      sha256 "c7559fd7d2f23d30e39d2e5039cc425b3ca1f0db8eec2cc2839e88c5e748a10e"
    end
  end

  def install
    bin.install "lagom"
  end
end
