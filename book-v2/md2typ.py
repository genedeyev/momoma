#!/usr/bin/env python3
"""Convert book-draft.md into a Typst body fragment.

This is intentionally pragmatic — it handles the patterns actually present in
the source draft, not the entire CommonMark spec. Output is a Typst snippet
that the book.typ master template includes.
"""

import re
import sys
import json
from pathlib import Path

src = Path(sys.argv[1]).read_text(encoding="utf-8")

# Normalize line endings
src = src.replace("\r\n", "\n")

# Drop the original H1 block and front-matter title — the book.typ master
# renders cover / half-title / title page itself.
HEADER_END = src.find("## Front matter")
assert HEADER_END > 0, "expected '## Front matter' marker in draft"
body = src[HEADER_END:]

# Strip the explicit "End of chapters 1-4" trailer; rendered as #endnote in master.
m = re.search(r"\n---\n\n\*End of chapters", body)
if m:
    body = body[: m.start()]


def escape_typst_text(s: str) -> str:
    """Escape characters that have special meaning in Typst markup mode.

    We deliberately do NOT escape '*' or '_' — those are emphasis markers in
    Markdown that we intentionally preserve as Typst emphasis markers (which
    use the same syntax for *bold*/_italic_-ish). However, '#' starts a code
    expression in Typst, so escape it. '@' is a label reference; escape.
    Backticks become `raw`. Square brackets / parens are fine inside text.
    """
    s = s.replace("\\", "\\\\")
    # Escape Typst-specific function/label triggers
    s = re.sub(r"(?<![\\])@", r"\\@", s)
    # '#' only needs escaping when it could begin a code expression: at start
    # of a line or after whitespace.
    s = re.sub(r"(^|(?<=\s))#", lambda m: m.group(1) + r"\#", s)
    s = s.replace("$", r"\$")
    return s


def convert_inline(s: str) -> str:
    """Convert inline markdown to Typst within a text fragment."""
    # Protect inline code spans first
    code_spans: list[str] = []

    def stash_code(m: re.Match) -> str:
        code_spans.append(m.group(1))
        return f"\x00CODE{len(code_spans)-1}\x00"

    s = re.sub(r"`([^`]+?)`", stash_code, s)

    # Protect markdown links [text](url)
    links: list[tuple[str, str]] = []

    def stash_link(m: re.Match) -> str:
        text, url = m.group(1), m.group(2)
        links.append((text, url))
        return f"\x00LINK{len(links)-1}\x00"

    s = re.sub(r"\[([^\]]+?)\]\(([^)]+?)\)", stash_link, s)

    # Now escape Typst specials in remaining text
    s = escape_typst_text(s)

    # Markdown emphasis: **bold** → *bold*; _italic_ stays as _italic_
    # Typst uses *bold* and _italic_ — same as Markdown for italic, but
    # Markdown bold is **double-asterisk**. Replace **...** → *...*
    s = re.sub(r"\*\*(.+?)\*\*", r"*\1*", s, flags=re.DOTALL)
    # Single-asterisk *italic* in Markdown → _italic_ in Typst to avoid
    # collision with *bold*
    # We do this AFTER bold pass because we already collapsed **..** to *..*
    # which we DO want as Typst bold. So we need to be careful: distinguish
    # the leftover single-asterisk (italic in markdown) from now-bold.
    # Approach: walk the string, treat *...* as italic ONLY if it's a span
    # that wouldn't be valid bold — but simpler: in our source the italics
    # are single-asterisk and bolds were double; after the **->* collapse,
    # both are now *...*. The rendered output as *bold* is fine semantically
    # — italics will render bold. To preserve italics, we need to detect them
    # in the original. Let's redo this more carefully.

    # Reset: redo from a fresh escape, but distinguish first.
    return s, code_spans, links


def convert_inline_v2(s: str) -> str:
    """Inline converter: handles nested code/link/bold/italic with shared state.

    Strategy:
      1. Stash code spans, links, bolds, italics → placeholder tokens.
      2. Escape Typst specials in remaining plain text.
      3. Iteratively restore placeholders. The inner contents of stashed
         items may contain other placeholders; we keep substituting until
         no placeholder remains.
    """
    code_spans: list[str] = []
    links: list[tuple[str, str]] = []
    bolds: list[str] = []
    italics: list[str] = []

    def stash_code(m: re.Match) -> str:
        code_spans.append(m.group(1))
        return f"\x00C{len(code_spans)-1}\x00"

    def stash_link(m: re.Match) -> str:
        text, url = m.group(1), m.group(2)
        links.append((text, url))
        return f"\x00L{len(links)-1}\x00"

    def stash_bold(m: re.Match) -> str:
        bolds.append(m.group(1))
        return f"\x00B{len(bolds)-1}\x00"

    def stash_italic(m: re.Match) -> str:
        italics.append(m.group(1))
        return f"\x00I{len(italics)-1}\x00"

    s = re.sub(r"`([^`]+?)`", stash_code, s)
    s = re.sub(r"\[([^\]]+?)\]\(([^)]+?)\)", stash_link, s)
    s = re.sub(r"\*\*(.+?)\*\*", stash_bold, s, flags=re.DOTALL)
    s = re.sub(r"(?<!\*)\*([^\*\n]+?)\*(?!\*)", stash_italic, s)

    # Escape plain text (preserves placeholder tokens)
    s = escape_typst_text(s)

    # Iteratively restore until no placeholder left.
    placeholder_re = re.compile(r"\x00([CLBI])(\d+)\x00")
    for _ in range(20):  # safety bound
        if not placeholder_re.search(s):
            break

        def restore(m: re.Match) -> str:
            kind, idx_s = m.group(1), m.group(2)
            idx = int(idx_s)
            if kind == "C":
                inner = code_spans[idx]
                return (
                    "#raw(\""
                    + inner.replace("\\", "\\\\").replace('"', '\\"')
                    + "\")"
                )
            if kind == "L":
                text, url = links[idx]
                text_conv = convert_inline_v2(text)
                return f"#link(\"{url}\")[{text_conv}]"
            if kind == "B":
                inner = bolds[idx]
                inner_escaped = escape_typst_text(inner)
                return f"#strong[{inner_escaped}]"
            if kind == "I":
                inner = italics[idx]
                inner_escaped = escape_typst_text(inner)
                return f"#emph[{inner_escaped}]"
            return m.group(0)

        s = placeholder_re.sub(restore, s)

    return s


def _convert_inline_inner(s: str) -> str:
    """Compatibility shim — same as convert_inline_v2."""
    return convert_inline_v2(s)


def render_table(lines: list[str]) -> str:
    """Render a markdown pipe-table as a Typst table block.

    `lines` is a list of pipe lines, the second of which is the alignment row.
    """
    rows = [
        [cell.strip() for cell in re.split(r"(?<!\\)\|", line.strip().strip("|"))]
        for line in lines
        if line.strip()
    ]
    header = rows[0]
    align_row = rows[1]
    body_rows = rows[2:]

    aligns = []
    for cell in align_row:
        c = cell.strip()
        if c.startswith(":") and c.endswith(":"):
            aligns.append("center")
        elif c.endswith(":"):
            aligns.append("right")
        else:
            aligns.append("left")

    n = len(header)
    out = ["#book-table("]
    out.append(f"  columns: {n},")
    align_str = ", ".join(aligns)
    out.append(f"  align: ({align_str}),")
    out.append("  header: (")
    for h in header:
        out.append(f"    [{convert_inline_v2(h)}],")
    out.append("  ),")
    for row in body_rows:
        # pad to n columns
        while len(row) < n:
            row.append("")
        out.append("  (")
        for cell in row[:n]:
            out.append(f"    [{convert_inline_v2(cell)}],")
        out.append("  ),")
    out.append(")")
    return "\n".join(out)


def main() -> None:
    lines = body.split("\n")
    out: list[str] = []
    i = 0
    in_summary = False
    summary_buf: list[str] = []

    def flush_summary():
        nonlocal in_summary, summary_buf
        if not in_summary:
            return
        out.append("#chapter-summary[")
        for line in summary_buf:
            out.append(line)
        out.append("]")
        in_summary = False
        summary_buf = []

    while i < len(lines):
        line = lines[i]

        # Hard horizontal rule (--- on its own line)
        if line.strip() == "---":
            flush_summary()
            out.append("#section-rule()")
            i += 1
            continue

        # Code block (decision tree placeholder etc.)
        if line.startswith("```"):
            flush_summary()
            j = i + 1
            buf = []
            while j < len(lines) and not lines[j].startswith("```"):
                buf.append(lines[j])
                j += 1
            content = "\n".join(buf)
            # Special-case the decision tree
            if "Q1: Is the underlying asset" in content:
                out.append("#decision-tree-ch1()")
            else:
                # Generic raw block
                escaped = content.replace("\\", "\\\\").replace('"', '\\"')
                out.append(
                    "#block(width: 100%, fill: surface-subtle, inset: 10pt, stroke: (left: 1.6pt + brand-gold), radius: 2pt)["
                )
                out.append(
                    f"#text(font: mono, size: 8.5pt, fill: text-primary)[#raw(\"{escaped}\")]"
                )
                out.append("]")
            i = j + 1
            continue

        # Markdown table
        if line.lstrip().startswith("|") and i + 1 < len(lines) and re.match(
            r"\s*\|[-:\s|]+\|\s*$", lines[i + 1]
        ):
            flush_summary()
            tbl = []
            while i < len(lines) and lines[i].lstrip().startswith("|"):
                tbl.append(lines[i])
                i += 1
            out.append(render_table(tbl))
            continue

        # Headings
        m = re.match(r"^(#{1,6})\s+(.*?)\s*$", line)
        if m:
            flush_summary()
            level = len(m.group(1))
            title = m.group(2)
            inner = convert_inline_v2(title)
            # Detect chapter summary trigger
            if level == 2 and re.match(r"\d+\.\d+\s+chapter\s+summary", title.lower()):
                in_summary = True
                i += 1
                continue
            out.append("=" * level + " " + inner)
            i += 1
            continue

        # Blockquote — render as note box
        if line.startswith("> "):
            flush_summary()
            buf = []
            while i < len(lines) and (lines[i].startswith("> ") or lines[i] == ">"):
                buf.append(lines[i][2:] if lines[i].startswith("> ") else "")
                i += 1
            text = "\n".join(buf).strip()
            # If it looks like an epigraph (italic, opens chapter)
            if text.startswith("*") and text.endswith("*") and len(text) < 220:
                inner = text.strip("*")
                out.append(f"#epigraph[{convert_inline_v2(inner)}]")
            else:
                out.append(f"#note-box[{convert_inline_v2(text)}]")
            continue

        # Bullet list
        if re.match(r"^[-*]\s+", line):
            flush_summary() if not in_summary else None
            buf = []
            while i < len(lines) and (
                re.match(r"^[-*]\s+", lines[i]) or lines[i].startswith("    ")
            ):
                buf.append(lines[i])
                i += 1
            # In summary mode, capture; otherwise emit list directly
            if in_summary:
                # Convert each `- ` into a Typst list item but keep raw markdown-ish
                for b in buf:
                    if re.match(r"^[-*]\s+", b):
                        item = re.sub(r"^[-*]\s+", "", b)
                        summary_buf.append("- " + convert_inline_v2(item))
                    else:
                        summary_buf.append(convert_inline_v2(b))
                continue
            for b in buf:
                if re.match(r"^[-*]\s+", b):
                    item = re.sub(r"^[-*]\s+", "", b)
                    out.append("- " + convert_inline_v2(item))
                else:
                    out.append("  " + convert_inline_v2(b))
            continue

        # Numbered list
        if re.match(r"^\d+\.\s+", line):
            flush_summary() if not in_summary else None
            buf = []
            while i < len(lines) and (
                re.match(r"^\d+\.\s+", lines[i]) or lines[i].startswith("    ")
            ):
                buf.append(lines[i])
                i += 1
            for b in buf:
                if re.match(r"^\d+\.\s+", b):
                    item = re.sub(r"^\d+\.\s+", "", b)
                    out.append("+ " + convert_inline_v2(item))
                else:
                    out.append("  " + convert_inline_v2(b))
            continue

        # Plain paragraph (collect until blank)
        if line.strip() == "":
            if in_summary:
                summary_buf.append("")
            else:
                out.append("")
            i += 1
            continue

        # default: paragraph text — accumulate to next blank
        para = [line]
        i += 1
        while i < len(lines) and lines[i].strip() != "" and not (
            re.match(r"^#{1,6}\s", lines[i])
            or lines[i].lstrip().startswith("|")
            or lines[i].startswith("```")
            or lines[i].startswith("> ")
            or re.match(r"^[-*]\s", lines[i])
            or re.match(r"^\d+\.\s", lines[i])
            or lines[i].strip() == "---"
        ):
            para.append(lines[i])
            i += 1
        para_text = " ".join(p.strip() for p in para)
        converted = convert_inline_v2(para_text)
        if in_summary:
            summary_buf.append(converted)
        else:
            out.append(converted)

    flush_summary()

    # Clean: collapse runs of >2 blank lines
    txt = "\n".join(out)
    txt = re.sub(r"\n{3,}", "\n\n", txt)
    sys.stdout.write(txt)


if __name__ == "__main__":
    main()
