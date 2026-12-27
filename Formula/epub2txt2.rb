class Epub2txt2 < Formula
  desc "Command-line utility for extracting text from EPUB documents"
  homepage "https://github.com/kevinboone/epub2txt2"
  url "https://github.com/kevinboone/epub2txt2/archive/0fbee89e89b0550d7adfeccf5e60fa3bf32f3d59.tar.gz"
  version "2.11"
  sha256 "9b2f3bb902c78c9a43a8030d3a6b7863f8b1b2d11257dd07741e2029bcf6aae6"
  license "GPL-3.0-only"

  depends_on "unzip"

  def install
    system "make"
    bin.install "epub2txt"
    man1.install "man1/epub2txt.1"
  end

end
