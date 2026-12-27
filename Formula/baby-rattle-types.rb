class BabyRattleTypes < Formula
  desc "One type system for 29 languages: say in a comment what a number may be"
  homepage "https://github.com/punnerud/baby-rattle-types"
  url "https://github.com/punnerud/baby-rattle-types/archive/eb6df2cb374a26f1411652ec37e622ad6b0f6b35.tar.gz"
  version "0.3.0"
  sha256 "2bdd6b2a22dd7e1156f51ce5d8bc5d9165de69472aa5f3e253f94342e66e6cbb"
  revision 33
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
