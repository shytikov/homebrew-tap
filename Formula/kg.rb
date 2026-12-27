class Kg < Formula
  desc "Lightweight UTF-8 terminal text editor with Emacs keybindings"
  homepage "https://github.com/troglobit/kg"
  url "https://github.com/troglobit/kg/releases/download/v1.2.0/kg-v1.2.0.tar.gz"
  sha256 "e26f3fc43157b3e632eb4018a4f4fda849f931e267d507b1f933934d421bceeb"
  license "BSD-2-Clause"

  def install
    system "make"
    bin.install "src/kg"
    man1.install "doc/kg.1"
  end
end
