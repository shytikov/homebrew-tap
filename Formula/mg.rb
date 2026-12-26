class Mg < Formula
  desc "Micro (GNU) Emacs-like text editor"
  homepage "https://github.com/troglobit/mg"
  url "https://github.com/troglobit/mg/releases/download/v4.8/mg-4.8.tar.gz"
  sha256 "537126417630c0981ff21eb1a6ee5a657d5007a5e9041b145827e825cce45ef5"
  license "Unlicense"

  def install
    system "./configure", "--prefix=#{prefix}", "--without-curses"
    system "make"
    system "make", "install"
  end
end
