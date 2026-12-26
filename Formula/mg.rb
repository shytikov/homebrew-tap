class Mg < Formula
  desc "Micro (GNU) Emacs-like text editor"
  homepage "https://github.com/troglobit/mg"
  url "https://github.com/troglobit/mg/releases/download/v5.0/mg-5.0.tar.gz"
  sha256 "e72497b10a743e25b6e9bcb3f46b91ae2dcd3b3b25696d6c2a0c228bbc3e8cbf"
  license "Unlicense"

  def install
    system "./configure", "--prefix=#{prefix}", "--without-curses"
    system "make"
    system "make", "install"
  end
end
