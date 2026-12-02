import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from build import LatexSyntaxError, transform_source


class LatexTransformTests(unittest.TestCase):
    def test_inline_latex(self):
        result = transform_source(r"Euler used $\sin x + \frac{a}{b}$ here.")
        self.assertEqual(result, r'Euler used #mi("\\sin x + \\frac{a}{b}") here.')

    def test_display_latex(self):
        result = transform_source("\\[\n\\int_a^b f(x)\\,dx\n\\]")
        self.assertEqual(result, '#equ("\\n\\\\int_a^b f(x)\\\\,dx\\n")')

    def test_dollar_display_latex(self):
        self.assertEqual(transform_source(r"$$\frac{a}{b}$$"), r'#equ("\\frac{a}{b}")')

    def test_parenthesized_inline_latex(self):
        self.assertEqual(transform_source(r"\(\alpha+\beta\)"), r'#mi("\\alpha+\\beta")')

    def test_raw_code_is_untouched(self):
        source = "#code[`let x = \"$raw$\";`]"
        self.assertEqual(transform_source(source), source)

    def test_string_and_comments_are_untouched(self):
        source = '"$literal$" // $comment$\n/* $block$ */'
        self.assertEqual(transform_source(source), source)

    def test_escaped_dollar_is_untouched(self):
        self.assertEqual(transform_source(r"Price: \$5"), r"Price: \$5")

    def test_unterminated_math_has_location(self):
        with self.assertRaisesRegex(LatexSyntaxError, "line 1"):
            transform_source(r"$\frac{a}{b}")


if __name__ == "__main__":
    unittest.main()
