class Lagom < Formula
  desc "Offline terminal EPUB reader with agentic-style text streaming"
  homepage "https://github.com/shytikov/lagom"
  version "1.2.0"

  on_arm do
    url "https://github.com/shytikov/lagom/releases/download/v1.2.0/darwin-arm64.zip"
    sha256 "64540514c8a2578a6bc4e73857f5ab2a786515635e946e19516244a3c6a56d62"
  end

  on_intel do
    url "https://github.com/shytikov/lagom/releases/download/v1.2.0/darwin-amd64.zip"
    sha256 "c98f15a0a3f3aec960ad4cc8dcc9362bf12ba174f1eb2d2ffacc81ceaae533b7"
  end

  on_linux do
    on_arm do
      url "https://github.com/shytikov/lagom/releases/download/v1.2.0/linux-arm64.zip"
      sha256 "064c1562523b32e1bc64ba14e8824301b4718ec7f217b156cb81021f90c632a7"
    end

    on_intel do
      url "https://github.com/shytikov/lagom/releases/download/v1.2.0/linux-amd64.zip"
      sha256 "fe35cc741de60c9a2503e220bc6597d60f286d763c33e40210e5b50792a1d0ee"
    end
  end

  def install
    bin.install "lagom"
  end
end
