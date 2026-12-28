class BabyRattleTypes < Formula
  desc "One type system for 29 languages: say in a comment what a number may be"
  homepage "https://github.com/punnerud/baby-rattle-types"
  url "https://github.com/punnerud/baby-rattle-types/archive/5717436c5c578a4248453e5e544753d1b2fb6c61.tar.gz"
  version "0.3.0"
  sha256 "2a2433d38c8360e9307e67650a41c8a5f7ff440c372f09377a93741e4ff926c2"
  revision 41
  license "Apache-2.0"
  head "https://github.com/punnerud/baby-rattle-types.git", branch: "main"

  depends_on "python@3.13"

  # The parsers come as ready-built wheels, which brew must leave as they are
  skip_clean "libexec"

  def install
    system Formula["python@3.13"].opt_bin/"python3.13", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--quiet", "--disable-pip-version-check", buildpath
    bin.install_symlink libexec/"bin/baby", libexec/"bin/baby-rattle-types", libexec/"bin/rattle-types"
  end

  test do
    (testpath/"rattle.types").write "type Seats = 1 <= self <= 500\n"
    (testpath/"a.py").write "# rattle: (total: int, seats: Seats) -> int\ndef each(total, seats):\n    return total // seats\n"
    assert_match "ok", shell_output("#{bin}/baby #{testpath}")
    (testpath/"b.py").write "# rattle: (total: int, seats: int) -> int\ndef part(total, seats):\n    return total // seats\n"
    assert_match "divisor may be 0", shell_output("#{bin}/baby #{testpath}/b.py", 1)
  end
end
