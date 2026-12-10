class Mg < Formula
  desc "Micro (GNU) Emacs-like text editor"
  homepage "https://github.com/troglobit/mg"
  url "https://github.com/troglobit/mg/releases/download/v4.7/mg-4.7.tar.gz"
  sha256 "c8a38ad43a260874a3b5471963253e1a4dbdaf251e71ff451bc1fef000d1166c"
  license "Unlicense"

  def install
    system "./configure", "--prefix=#{prefix}", "--without-curses"
    system "make"
    system "make", "install"
  end
end
