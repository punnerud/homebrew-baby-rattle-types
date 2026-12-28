class BabyRattleTypes < Formula
  desc "One type system for 29 languages: say in a comment what a number may be"
  homepage "https://github.com/punnerud/baby-rattle-types"
  url "https://github.com/punnerud/baby-rattle-types/archive/b3e8df91d9c1d0396857fec1822ea8799fe749e4.tar.gz"
  version "0.3.0"
  sha256 "884db449a4542fae2ad8405d30e054d63db49219e91d6a24eefa1c0341c5e9df"
  revision 40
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
