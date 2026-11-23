class Kg < Formula
  desc "Lightweight UTF-8 terminal text editor with Emacs keybindings"
  homepage "https://github.com/troglobit/kg"
  url "https://github.com/troglobit/kg/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "790dd54b2deed167393b48437dae895467f0ab4e0a52cf74394c63334aaef5c2"
  license "BSD-2-Clause"

  def install
    system "make"
    system "make", "install", "prefix=#{prefix}"
  end
end
