class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.10.1/darwin-arm64.zip"
      sha256 "30a978ce99340f85c43a3e12dc6f8b21d7b781c5e1929b4c7da9c9edf55e8df7"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.10.1/darwin-amd64.zip"
      sha256 "75025ab5185c7e704a9db67af686e2ccb7a4b59e3569654a95926f25887ab84c"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.10.1/linux-arm64.zip"
      sha256 "a5fdd0943635a92cdb6054f81383b94ffc84c097a692f9f44db3e8e53bdac179"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.10.1/linux-amd64.zip"
      sha256 "b4b8bc9290a092762a9f677e7a408e08e8414e8b91c75f2a5ea1207720e0fb72"
    end
  end

  def install
    bin.install "lagom"
  end

  test do
    assert_match "Lagom EPUB reader", shell_output("#{bin}/lagom -help")
  end
end
