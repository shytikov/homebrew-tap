class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.10.3/darwin-arm64.zip"
      sha256 "2650d7748baff01576bb9e2fc9f7dbcb3de5b338f4cde08f266c8959f0fe9d43"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.10.3/darwin-amd64.zip"
      sha256 "c2ef1f2ac38cecb9b821483d3885e2ab486d5bd101408a459b7e26c4148ffc97"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shytikov/lagom/releases/download/v1.10.3/linux-arm64.zip"
      sha256 "89b6abad67a503c9dcf15b8444c061c53f110f5e1a5b0fc24144d45b0bdd637c"
    else
      url "https://github.com/shytikov/lagom/releases/download/v1.10.3/linux-amd64.zip"
      sha256 "aa78781b5123990814f82d86773c67394f67d50c8fd647e5d5f8c00852c34c6c"
    end
  end

  def install
    bin.install "lagom"
  end

  test do
    assert_match "Lagom EPUB reader", shell_output("#{bin}/lagom -help")
  end
end
