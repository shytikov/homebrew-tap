class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"
  version "1.8.0"

  on_arm do
    url "https://github.com/shytikov/lagom/releases/download/v1.8.0/darwin-arm64.zip"
    sha256 "c15b1c517afa593767837bf0cd5e9fb0af32a291538cf6837d8d463a2f5d0bf9"
  end

  on_intel do
    url "https://github.com/shytikov/lagom/releases/download/v1.8.0/darwin-amd64.zip"
    sha256 "d6bb29405d9152ec84b557be56e65c623f4cf05ab0effcc743ae9693acdb4c87"
  end

  on_linux do
    on_arm do
      url "https://github.com/shytikov/lagom/releases/download/v1.8.0/linux-arm64.zip"
      sha256 "73ce3f68f13215814556a548c52d82aad51b61b540a8baaff6306885ea117b1d"
    end

    on_intel do
      url "https://github.com/shytikov/lagom/releases/download/v1.8.0/linux-amd64.zip"
      sha256 "a94ec1ebe83368b50c9c6178fc438587a298f55c6c09c2b4079fec153c744edf"
    end
  end

  def install
    bin.install "lagom"
  end
end
