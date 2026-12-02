#!/usr/bin/env python3
"""Build Typst slides with LaTeX-style inline and display mathematics.

`$...$` and `\\(...\\)` become #mi(...); `\\[...\\]` and `$$...$$`
become #equ(...). Raw code, quoted strings, and comments are left unchanged.
"""

from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parent
FONTS = ROOT / "fonts"


class LatexSyntaxError(ValueError):
    """An unterminated LaTeX delimiter in a Typst source file."""


def _location(source: str, offset: int) -> str:
    line = source.count("\n", 0, offset) + 1
    column = offset - source.rfind("\n", 0, offset)
    return f"line {line}, column {column}"


def _quoted_end(source: str, start: int, quote: str) -> int:
    i = start + 1
    while i < len(source):
        if source[i] == "\\":
            i += 2
            continue
        if source[i] == quote:
            return i + 1
        i += 1
    raise LatexSyntaxError(f"unterminated string at {_location(source, start)}")


def _raw_end(source: str, start: int) -> int:
    ticks = 1
    while start + ticks < len(source) and source[start + ticks] == "`":
        ticks += 1
    delimiter = "`" * ticks
    end = source.find(delimiter, start + ticks)
    if end < 0:
        raise LatexSyntaxError(f"unterminated raw text at {_location(source, start)}")
    return end + ticks


def _dollar_end(source: str, start: int, delimiter: str) -> int:
    i = start
    while True:
        end = source.find(delimiter, i)
        if end < 0:
            raise LatexSyntaxError(f"unterminated {delimiter} math at {_location(source, start - len(delimiter))}")
        if end > 0 and source[end - 1] == "\\":
            i = end + len(delimiter)
            continue
        return end


def _call(name: str, latex: str) -> str:
    # JSON string escaping is also valid for Typst double-quoted strings.
    return f"{name}({json.dumps(latex, ensure_ascii=False)})"


def transform_source(source: str) -> str:
    """Translate LaTeX math delimiters while preserving non-math source text."""
    out: list[str] = []
    i = 0
    while i < len(source):
        if source.startswith("//", i) and (i == 0 or source[i - 1] in " \t\n"):
            end = source.find("\n", i)
            end = len(source) if end < 0 else end
            out.append(source[i:end])
            i = end
            continue
        if source.startswith("/*", i):
            depth = 1
            j = i + 2
            while j < len(source) and depth:
                if source.startswith("/*", j):
                    depth += 1
                    j += 2
                elif source.startswith("*/", j):
                    depth -= 1
                    j += 2
                else:
                    j += 1
            if depth:
                raise LatexSyntaxError(f"unterminated block comment at {_location(source, i)}")
            out.append(source[i:j])
            i = j
            continue
        if source[i] == '"':
            end = _quoted_end(source, i, '"')
            out.append(source[i:end])
            i = end
            continue
        if source[i] == "`":
            end = _raw_end(source, i)
            out.append(source[i:end])
            i = end
            continue
        if source.startswith("\\[", i):
            end = source.find("\\]", i + 2)
            if end < 0:
                raise LatexSyntaxError(f"unterminated display math at {_location(source, i)}")
            out.append(_call("#equ", source[i + 2:end]))
            i = end + 2
            continue
        if source.startswith("\\(", i):
            end = source.find("\\)", i + 2)
            if end < 0:
                raise LatexSyntaxError(f"unterminated inline math at {_location(source, i)}")
            out.append(_call("#mi", source[i + 2:end]))
            i = end + 2
            continue
        if source.startswith("$$", i):
            end = _dollar_end(source, i + 2, "$$")
            out.append(_call("#equ", source[i + 2:end]))
            i = end + 2
            continue
        if source[i] == "$":
            end = _dollar_end(source, i + 1, "$")
            if end == i + 1:
                raise LatexSyntaxError(f"empty inline math at {_location(source, i)}")
            out.append(_call("#mi", source[i + 1:end]))
            i = end + 1
            continue
        if source[i] == "\\" and i + 1 < len(source):
            # Preserve escaped dollar signs and other Typst escapes verbatim.
            out.append(source[i:i + 2])
            i += 2
            continue
        out.append(source[i])
        i += 1
    return "".join(out)


def compile_document(source: Path, output: Path) -> None:
    """Compile using the Python package when available, otherwise the CLI."""
    source = source.resolve()
    output = output.resolve()
    if not source.is_file():
        raise FileNotFoundError(source)
    if not FONTS.is_dir():
        raise FileNotFoundError(f"Bundled font directory is missing: {FONTS}")
    output.parent.mkdir(parents=True, exist_ok=True)
    temporary = source.with_name(f".{source.stem}.latex-{os.getpid()}.typ")
    temporary.write_text(transform_source(source.read_text(encoding="utf-8")), encoding="utf-8")
    try:
        try:
            import typst  # type: ignore
        except ImportError:
            typst = None
        if typst is not None:
            typst.compile(
                str(temporary), output=str(output), root=str(ROOT),
                font_paths=[str(FONTS)], ignore_system_fonts=True,
            )
        else:
            executable = shutil.which("typst")
            if executable is None:
                raise RuntimeError(
                    "Install Typst 0.15.x or run: python3 -m pip install typst==0.15.2"
                )
            subprocess.run([
                executable, "compile", "--root", str(ROOT),
                "--font-path", str(FONTS), "--ignore-system-fonts",
                str(temporary), str(output),
            ], check=True)
    finally:
        temporary.unlink(missing_ok=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="Typst source file, for example example.typ")
    parser.add_argument("-o", "--output", type=Path, help="PDF path; defaults beside the source")
    args = parser.parse_args()
    output = args.output or args.source.with_suffix(".pdf")
    compile_document(args.source, output)
    print(f"Built {output.resolve()}")


if __name__ == "__main__":
    main()
