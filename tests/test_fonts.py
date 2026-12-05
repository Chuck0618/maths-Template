import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


class BundledFontTests(unittest.TestCase):
    def test_no_unbundled_font_aliases(self):
        forbidden = (
            '"monospace"', '"sans-serif"', '"serif"', '"Consolas"',
            '"Liberation Mono"', '"WenQuanYi Zen Hei"', '"Georgia"',
            'font-family="Georgia', 'font-family="serif',
        )
        for relative in ('metadata.typ', 'template.typ', 'images/logo.svg'):
            content = (ROOT / relative).read_text(encoding='utf-8')
            for token in forbidden:
                with self.subTest(file=relative, token=token):
                    self.assertNotIn(token, content)

    def test_required_font_files_are_nonempty(self):
        required = (
            'OpenSans-Regular.ttf', 'OpenSans-Bold.ttf', 'OpenSans-Italic.ttf',
            'Marcellus-Regular.ttf', 'NotoSansCJK-Regular.ttc',
            'NotoSansCJK-Bold.ttc', 'NotoSerifCJK-Regular.ttc',
            'NotoSerifCJK-Bold.ttc', 'NotoSansMono-Regular.ttf',
            'NotoSansMono-Bold.ttf', 'NewCMMath-Book.otf',
            'DejaVuSansMono.ttf', 'DejaVuSansMono-Bold.ttf',
        )
        for name in required:
            with self.subTest(font=name):
                self.assertGreater((ROOT / 'fonts' / name).stat().st_size, 1000)


if __name__ == '__main__':
    unittest.main()
