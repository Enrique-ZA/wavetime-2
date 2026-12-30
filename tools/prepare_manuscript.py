"""Draft.md -> Rxiv-Maker manuscript (MANUSCRIPT/00_CONFIG.yml, 01_MAIN.md) and single-column template.

Single-column adaptation following FiberFold/scripts/prepare_manuscript.py and Paper/RXIV-HOWTO.md.
paper2/Draft.md is read-only and never modified by this script.
"""
from pathlib import Path
import json
import re
import yaml

ROOT = Path(__file__).resolve().parents[1]
MAN = ROOT / "MANUSCRIPT"
MAN.mkdir(parents=True, exist_ok=True)
SRC_PATH = ROOT / "Draft.md"
SRC = SRC_PATH.read_text(encoding="utf-8")
assert SRC.startswith("---\n"), f"{SRC_PATH.name} must open with YAML front matter"
_, FRONT, AFTER = SRC.split("---\n", 2)
META = yaml.safe_load(FRONT)
TITLE = META["title"]
AUTHOR = META["author"]
EMAIL = META["email"]
DATE = str(META.get("date", "December 2026"))
SHORT = "Wavetime II: 3D ADM, Mitosis, E5 Topology, Nonlocality \\& Recovery"

# Split Abstract (supporting H1 "# Abstract")
m_abs = re.search(r"(?m)^# Abstract\s*\n", AFTER)
assert m_abs, "Missing '# Abstract' heading"
rest = AFTER[m_abs.end():]
abstract, rest = rest.split("\n---\n", 1)

# Pull out **Keywords:** line into 00_CONFIG.yml so it is not duplicated
KEYWORDS = []
m_kw = re.search(r"(?m)^\*\*Keywords:\*\*\s*(.+?)\s*$", abstract)
if m_kw:
    kw_raw = m_kw.group(1).rstrip(".")
    # Keep clean LaTeX-safe keywords (avoid bare '_' outside math mode)
    KEYWORDS = [re.sub(r"\$([^$]+)\$", r"$\1$", k.strip()).replace("–", "--") for k in kw_raw.split(";") if k.strip()]
    # For any keyword containing '_' outside math, escape it
    KEYWORDS = [k if "$" in k else k.replace("_", "\\_") for k in KEYWORDS]
    abstract = (abstract[:m_kw.start()] + abstract[m_kw.end():]).strip()

# Split body and References (supporting H1 "# References")
m_refs = re.search(r"(?m)^# References\s*\n", rest)
assert m_refs, "Missing '# References' heading"
body = rest[:m_refs.start()]
refs = rest[m_refs.end():]
assert body.lstrip().startswith("# Introduction"), f"Unexpected body start: {body[:80]!r}"

# ---------------------------------------------------------------------------
# Pre-normalization: dedent multi-line indented $$ ... $$ blocks & stray 4-space lines
# ---------------------------------------------------------------------------
def dedent_display_math(text: str) -> str:
    lines = text.splitlines()
    out = []
    in_math = False
    for line in lines:
        if not in_math:
            m = re.match(r"^[ \t]+\$\$(.*)$", line)
            if m:
                rest_m = m.group(1)
                # Ensure blank line before display math so markdown exits list cleanly
                if out and out[-1].strip():
                    out.append("")
                out.append("$$" + rest_m)
                if not (rest_m.rstrip().endswith("$$") and len(rest_m.strip()) >= 2):
                    in_math = True
                else:
                    out.append("")
                continue
            if line.strip() == "$$":
                if out and out[-1].strip():
                    out.append("")
                out.append("$$")
                in_math = True
                continue
            out.append(line)
        else:
            stripped = line.lstrip()
            out.append(stripped)
            if stripped.strip() == "$$":
                in_math = False
                out.append("")
    assert not in_math, "Unclosed display math $$ block during dedent"
    return "\n".join(out)


def convert_blockquotes(text: str) -> str:
    """Convert markdown '> ' blockquotes OUTSIDE display math $$ ... $$ blocks."""
    lines = text.splitlines()
    out = []
    in_quote = False
    in_math = False
    for line in lines:
        if line.strip() == "$$":
            if in_quote:
                out.append("QUOTEENDPH")
                in_quote = False
            in_math = not in_math
            out.append(line)
            continue
        if in_math:
            out.append(line)
            continue
        if line.startswith("> "):
            if not in_quote:
                out.append("QUOTEBEGINPH")
                in_quote = True
            out.append(line[2:])
        elif line == ">":
            if not in_quote:
                out.append("QUOTEBEGINPH")
                in_quote = True
            out.append("")
        else:
            if in_quote:
                out.append("QUOTEENDPH")
                in_quote = False
            out.append(line)
    if in_quote:
        out.append("QUOTEENDPH")
    return "\n".join(out)


body = dedent_display_math(body)
# Dedent any stray 4-space continuation lines after display math (prevents accidental verbatim blocks)
body = re.sub(r"(?m)^[ \t]{4}(?=[^\s\d\-*])", "", body)
body = convert_blockquotes(body)

# Insert ENUMSTARTPH markers when a numbered list is interrupted by display math
lines = body.split("\n")
for i, l in enumerate(lines):
    m = re.match(r"^(\d+)\. ", l)
    if m and int(m.group(1)) > 1:
        j = i - 1
        while j >= 0 and not lines[j].strip():
            j -= 1
        if j >= 0 and (not re.match(r"^\d+\. |^\s", lines[j]) or re.match(r"^[ \t]+[-*] ", lines[j])):
            lines[i] = f"{m.group(1)}. ENUMSTARTPH{m.group(1)}X " + l[m.end():]
body = "\n".join(lines)

# Convert any markdown-escaped \& outside math to bare & (escaper re-adds \&)
body = re.sub(r"\\&", "&", body)

# ---------------------------------------------------------------------------
# Code spans & safe prose escaping
# ---------------------------------------------------------------------------
UNITS = r"MiB|GiB|KiB|KB|MB|GB|TB|ms|s|Hz|GHz|MHz|kHz|MeV|GeV|eV|km/s|km|m|cm|mm|pt|px|deg"
SYM = [("->", "$\\rightarrow$"), (">=", "$\\geq$"), ("<=", "$\\leq$"), ("~", "$\\sim$")]


def is_quantity(s):
    if not re.search(r"\d", s) or "\\" in s or "_" in s or "0x" in s or "$" in s or ".." in s:
        return False
    if re.search(r"[^\x00-\x7F]", s):
        return False
    if re.fullmatch(r"(?:v\d+(?:\.\d+)*|2D|3D|4D|E\d|T\d|K\d|C\d|S\d|L\d|D\d|P\d|A\d|B\d)", s):
        return False
    rest_s = re.sub(r"(?<=\d)x\b", "", s)
    rest_s = re.sub(r"(?:\b|(?<=\d))(?:%s)\b" % UNITS, "", rest_s)
    return not re.search(r"[A-Za-z]", rest_s)


def quantity(s):
    s = re.sub(r"(\d+|\([\d/]+\))\^(-?\d+)", r"$\1^{\2}$", s)
    s = re.sub(r"(?<=\d)x\b", "$\\\\times$", s)
    for a, b in SYM:
        s = s.replace(a, b)
    return s


CODE, CODE_SRC = {}, {}
ESC = {
    "\\": "\\textbackslash{}", "{": "\\textbraceleft{}", "}": "\\textbraceright{}",
    "_": "\\_\\allowbreak{}", "&": "\\&", "#": "\\#", "%": "\\%", "$": "\\$",
    "^": "\\textasciicircum{}", "~": "\\textasciitilde{}",
    "/": "/\\allowbreak{}", ".": ".\\allowbreak{}", "-": "-\\allowbreak{}",
}


def code_tex(s):
    tex = "".join(ESC.get(ch, ch) for ch in s)
    tex = re.sub(r"(?<=[a-z])(?=[A-Z])", r"\\allowbreak{}", tex)
    tex = "\\texttt{" + tex + "}"
    key = f"CODEPH{len(CODE):05d}X"
    CODE[key] = tex
    CODE_SRC[key] = s
    return key


def span(s):
    return quantity(s) if is_quantity(s) else code_tex(s)


def code_spans(text):
    return re.sub(r"`([^`\n]+)`", lambda m: span(m.group(1)), text)


def restore_code(text, raw):
    return re.sub(
        r"CODEPH\d{5}X",
        lambda m: CODE[m.group(0)] if raw else "{{tex:" + CODE[m.group(0)] + "}}",
        text,
    )


# ---------------------------------------------------------------------------
# Figures: ![](figures/name.pdf)\n\n*Figure N: caption*
# ---------------------------------------------------------------------------
def image(m):
    name, ext, num, cap = m.group(1), m.group(2), m.group(3), m.group(4)
    return f"![](FIGURES/{name}.{ext})\n{{#fig:{name} width=\"0.96\\textwidth\" tex_position=\"htbp\"}} {cap}\n"


body, nimg = re.subn(
    r"^!\[[^\n]*\]\(figures/([\w-]+)\.(pdf|png)\)[ \t]*\n\n?\*Figure (\d+):\s*([^\n]*)\*[ \t]*$",
    image,
    body,
    flags=re.M,
)
fig_nums = [int(x) for x in re.findall(r"^\*Figure (\d+):", SRC, re.M)]
assert nimg == len(fig_nums) == 20, f"Expected 20 figures, matched {nimg} (in src: {len(fig_nums)})"
assert fig_nums == list(range(1, 21)), f"Bad figure numbering: {fig_nums}"

# Remove horizontal rules inside body
body = re.sub(r"(?m)^---\s*$", "", body)

# Protect math, code, headings, figures, placeholders during prose escaping
ARROWS = {"<->": "$\\leftrightarrow$", "->": "$\\rightarrow$", ">=": "$\\geq$", "<=": "$\\leq$"}
PROTECT = r"(`[^`\n]+`|\$\$.*?\$\$|(?<!\\)\$[^$\n]+\$|^#+ |QUOTEBEGINPH|QUOTEENDPH|\{\#fig:[^\n]+\}|!\[\]\(FIGURES/[^\n]+\))"


def escape_prose(text):
    def fix(m):
        if m.group(1):
            return m.group(1)
        tok = m.group(0)
        if tok == "&":
            return "\\&"
        if tok == "#":
            return "\\#"
        if tok in ARROWS:
            return ARROWS[tok]
        return "[" + code_tex(tok[1:-1]) + "]"

    return re.sub(
        PROTECT + r"|&|#|<->|->|>=|<=|\[[\w./\-]*_[\w./\-]*\]|\[[\w./\-]+\.(?:lean|py|json|md|sh|pdf)\]",
        fix,
        text,
        flags=re.S | re.M,
    )


from rxiv_maker.converters.md2tex import convert_markdown_to_latex


def cell_tex(s):
    return restore_code(convert_markdown_to_latex(s.strip()).strip(), raw=True)


def split_row(line):
    """Split a markdown pipe table row, ignoring pipes inside $...$, `...`, or escaped \\|."""
    s = line.strip()
    assert s.startswith("|") and s.endswith("|"), f"Malformed table row: {line!r}"
    inner = s[1:-1]
    cells, cur = [], []
    in_math = False
    in_code = False
    i = 0
    while i < len(inner):
        ch = inner[i]
        if ch == "\\" and i + 1 < len(inner) and inner[i + 1] in "|$`":
            cur.append(ch + inner[i + 1])
            i += 2
            continue
        if ch == "`" and not in_math:
            in_code = not in_code
        elif ch == "$" and not in_code:
            in_math = not in_math
        elif ch == "|" and not in_math and not in_code:
            cells.append("".join(cur))
            cur = []
            i += 1
            continue
        cur.append(ch)
        i += 1
    cells.append("".join(cur))
    return cells


def table_tex(rows, n, caption):
    cells = [[cell_tex(c) for c in r] for r in rows]
    k = len(cells[0])
    if k <= 3:
        size, pt = "\\footnotesize", 8.0
    elif k <= 6:
        size, pt = "\\scriptsize", 7.0
    else:
        size, pt = "\\fontsize{6.2}{7.5}\\selectfont", 6.2
    TW = 530.5  # single-column \textwidth of rxiv_maker_style.cls (letter - 38.5pt - 43pt)
    colsep = 3.5 if k <= 6 else 2.5

    def words(c):
        c = re.sub(
            r"CODEPH\d{5}X",
            lambda m: " ".join(re.split(r"[_/.\-]|(?<=[a-z])(?=[A-Z])", CODE_SRC[m.group(0)])),
            c,
        )
        return re.sub(r"\$[^$]*\$|[*`]", " ", c).split() or [""]

    need = [max(0.55 * pt * len(w) for r in rows for w in words(r[j])) + 2.0 for j in range(k)]
    lens = [max(8, min(160, sum(len(r[j]) for r in rows) / len(rows))) for j in range(k)]
    avail = TW - 2 * colsep * k
    spare = max(0.0, avail - sum(need))
    width = [need[j] + spare * lens[j] / sum(lens) for j in range(k)]
    scale = min(1.0, avail / sum(width)) * 0.992
    spec = "".join(
        f">{{\\raggedright\\arraybackslash\\hspace{{0pt}}}}p{{{w * scale / avail:.4f}\\dimexpr\\linewidth-{2 * colsep * k}pt\\relax}}"
        for w in width
    )
    head = " & ".join("\\textbf{" + c + "}" if not c.startswith("\\textbf") else c for c in cells[0]) + " \\\\"
    out = [
        "{" + size + f"\\setlength{{\\tabcolsep}}{{{colsep}pt}}\\renewcommand{{\\arraystretch}}{{1.16}}",
        "\\begin{longtable}{" + spec + "}",
        "\\caption{" + cell_tex(caption) + "}\\label{table:t" + str(n) + "}\\\\",
        "\\toprule",
        head,
        "\\midrule\\endfirsthead",
        "\\multicolumn{" + str(k) + "}{l}{\\textit{Table " + str(n) + " (continued)}}\\\\\\toprule",
        head,
        "\\midrule\\endhead",
        "\\bottomrule\\endlastfoot",
    ]
    out += [" & ".join(r) + " \\\\[1.5pt]" for r in cells[1:]]
    out += ["\\end{longtable}}"]
    return "{{tex:\n" + "\n".join(out) + "\n}}"


def convert_all_tables(text):
    """Convert every markdown pipe table + optional '*Table ...: caption*' line to single-column longtable."""
    lines = text.splitlines()
    out = []
    i = 0
    tnum = 0
    while i < len(lines):
        if lines[i].lstrip().startswith("|"):
            j = i
            while j < len(lines) and lines[j].lstrip().startswith("|"):
                j += 1
            block = lines[i:j]
            if any(re.match(r"^\s*\|[\s:\-\|]+\|\s*$", r) and "---" in r for r in block):
                tnum += 1
                rows = [split_row(l) for l in block]
                rows = [r for r in rows if not all(re.fullmatch(r"\s*:?-{3,}:?\s*", c) for c in r)]
                ncols = {len(r) for r in rows}
                assert len(ncols) == 1, f"Table {tnum} inconsistent column counts: {ncols}"
                cap = f"Summary table {tnum}."
                k = j
                while k < len(lines) and not lines[k].strip():
                    k += 1
                if k < len(lines):
                    mc = re.match(r"^\*Table\s+\d+:\s*(.+?)\*\s*$", lines[k].strip())
                    if mc:
                        cap = mc.group(1)
                        j = k + 1
                out.append(table_tex(rows, tnum, cap))
                out.append("")
                i = j
                continue
            else:
                out.extend(block)
                i = j
                continue
        out.append(lines[i])
        i += 1
    return "\n".join(out), tnum


body = code_spans(body)
body = escape_prose(body)
body, ntab = convert_all_tables(body)
print(f"Converted {nimg} figures and {ntab} longtables")

# Convert headings (# -> \FloatBarrier\section*, ## -> \subsection*, ### -> \subsubsection*)
LEVEL = {1: "section", 2: "subsection", 3: "subsubsection"}


def heading(m):
    lvl = len(m.group(1))
    num, txt = re.match(r"((?:\d+(?:\.\d+)*\.?\s+)?)(.*)", m.group(2).strip()).groups()
    fb = "\\FloatBarrier\n" if lvl == 1 else ""
    return "{{tex:" + fb + "\\" + LEVEL[lvl] + "*{" + num + cell_tex(txt) + "}}}"


body = re.sub(r"(?m)^(#{1,3}) (.+)$", heading, body)

# Format References as clean compact hanging-indent list
ref_items = [l.strip()[2:] for l in refs.strip().splitlines() if l.strip().startswith("- ")]
assert len(ref_items) == 67, f"Expected 67 unique refs, got {len(ref_items)}"


def fmt_ref(r):
    # Escape underscores & add break points inside DOIs/arXiv IDs/URLs
    def doi_fix(m):
        prefix, val = m.group(1), m.group(2)
        return prefix + val.replace("_", "\\_").replace("/", "/\\allowbreak{}")

    r = re.sub(r"(\b(?:doi:|arXiv:|https?://))([^\s,;)]+)", doi_fix, r)
    r = r.replace("\\_", "UNDRSCORPH")
    out = cell_tex(escape_prose(code_spans(r))).replace("UNDRSCORPH", "\\_")
    return f"\\item {out}"


refs_tex = (
    "{{tex:\\FloatBarrier\n\\section*{References}\n"
    "\\begin{list}{}{\\setlength{\\leftmargin}{1.6em}\\setlength{\\itemindent}{-1.6em}"
    "\\setlength{\\itemsep}{1.5pt}\\setlength{\\parsep}{0pt}\\footnotesize\\raggedright}\n"
    + "\n".join(fmt_ref(r) for r in ref_items)
    + "\n\\end{list}\n}}\n"
)

prose = lambda s: escape_prose(code_spans(s))
main = (
    f"# {TITLE}\n\n"
    f"## Abstract\n\n{prose(abstract.strip())}\n\n"
    f"## Main\n\n{body.strip()}\n\n"
    f"{refs_tex}"
)
main = restore_code(main, raw=False)
assert "CODEPH" not in main, "Unrestored CODEPH placeholder!"
(MAN / "01_MAIN.md").write_text(main, encoding="utf-8")

# ---------------------------------------------------------------------------
# 00_CONFIG.yml and 03_REFERENCES.bib
# ---------------------------------------------------------------------------
config = {
    "title": [{"long": TITLE}, {"short": SHORT}, {"lead_author": "Nelson"}],
    "date": "2026-12-30",
    "status": "draft",
    "use_line_numbers": False,
    "license": "CC BY 4.0",
    "acknowledge_rxiv_maker": False,
    "enable_doi_validation": False,
    "enable_inline_doi_resolution": False,
    "keywords": KEYWORDS[:12],
    "authors": [{"name": AUTHOR, "affiliations": ["Independent"], "corresponding_author": True, "email": EMAIL}],
    "affiliations": [{"shortname": "Independent", "full_name": "Independent researcher", "location": ""}],
    "bibliography": "03_REFERENCES.bib",
    "citation_style": "numbered",
}
(MAN / "00_CONFIG.yml").write_text(yaml.safe_dump(config, sort_keys=False, allow_unicode=True), encoding="utf-8")
(MAN / "03_REFERENCES.bib").write_text(
    "@article{saraiva2026rxiv, author={Saraiva, Bruno M. and Carlota, Rita and Brito, Ant{\\'o}nio D. and "
    "Hidalgo-Cenalmor, Iv{\\'a}n and Jacquemet, Guillaume and Henriques, Ricardo}, title={Rxiv-Maker: an automated "
    "template engine for streamlined scientific publications}, journal={Journal of Cell Science}, year={2026}, "
    "doi={10.1242/jcs.265183}}\n",
    encoding="utf-8",
)

# ---------------------------------------------------------------------------
# Single-column LaTeX template derived from paper2/rxiv-maker-main/src/tex/template.tex
# ---------------------------------------------------------------------------
t = (ROOT / "rxiv-maker-main/src/tex/template.tex").read_text(encoding="utf-8")
t = t.replace(
    "\\documentclass[times, twoside]{rxiv_maker_style}",
    "\\documentclass[times, twoside, onecolumn, rmabstract]{rxiv_maker_style}",
)

unicode_decls = "\n".join([
    "\\usepackage[utf8]{inputenc}",
    "\\usepackage{mathtools,booktabs,longtable,array,xurl,placeins}",
    "\\usepackage[scaled=0.86]{zi4}",
    "\\DisableLigatures[-]{encoding=*,family=tt*}",
    # All non-ASCII chars verified present in Draft.md + standard extras
    "\\DeclareUnicodeCharacter{00A7}{\\S}",
    "\\DeclareUnicodeCharacter{00B0}{\\ensuremath{^\\circ}}",
    "\\DeclareUnicodeCharacter{00B1}{\\ensuremath{\\pm}}",
    "\\DeclareUnicodeCharacter{00B2}{\\ensuremath{^2}}",
    "\\DeclareUnicodeCharacter{00B3}{\\ensuremath{^3}}",
    "\\DeclareUnicodeCharacter{00B7}{\\ensuremath{\\cdot}}",
    "\\DeclareUnicodeCharacter{00B9}{\\ensuremath{^1}}",
    "\\DeclareUnicodeCharacter{00C4}{\\\"A}",
    "\\DeclareUnicodeCharacter{00C5}{\\AA}",
    "\\DeclareUnicodeCharacter{00D7}{\\ensuremath{\\times}}",
    "\\DeclareUnicodeCharacter{00DC}{\\\"U}",
    "\\DeclareUnicodeCharacter{00E1}{\\'a}",
    "\\DeclareUnicodeCharacter{00E4}{\\\"a}",
    "\\DeclareUnicodeCharacter{00E8}{\\`e}",
    "\\DeclareUnicodeCharacter{00E9}{\\'e}",
    "\\DeclareUnicodeCharacter{00F3}{\\'o}",
    "\\DeclareUnicodeCharacter{00FC}{\\\"u}",
    "\\DeclareUnicodeCharacter{039B}{\\ensuremath{\\Lambda}}",
    "\\DeclareUnicodeCharacter{03B1}{\\ensuremath{\\alpha}}",
    "\\DeclareUnicodeCharacter{03B2}{\\ensuremath{\\beta}}",
    "\\DeclareUnicodeCharacter{03B3}{\\ensuremath{\\gamma}}",
    "\\DeclareUnicodeCharacter{03C1}{\\ensuremath{\\rho}}",
    "\\DeclareUnicodeCharacter{03C4}{\\ensuremath{\\tau}}",
    "\\DeclareUnicodeCharacter{03C8}{\\ensuremath{\\psi}}",
    "\\DeclareUnicodeCharacter{1D65}{\\ensuremath{_v}}",
    "\\DeclareUnicodeCharacter{2013}{--\\allowbreak}",
    "\\DeclareUnicodeCharacter{2014}{---\\allowbreak}",
    "\\DeclareUnicodeCharacter{2018}{`}",
    "\\DeclareUnicodeCharacter{2019}{'}",
    "\\DeclareUnicodeCharacter{201C}{``}",
    "\\DeclareUnicodeCharacter{201D}{''}",
    "\\DeclareUnicodeCharacter{207B}{\\ensuremath{^-}}",
    "\\DeclareUnicodeCharacter{2082}{\\textsubscript{2}}",
    "\\DeclareUnicodeCharacter{2115}{\\ensuremath{\\mathbb{N}}}",
    "\\DeclareUnicodeCharacter{2192}{\\ensuremath{\\rightarrow}}",
    "\\DeclareUnicodeCharacter{2203}{\\ensuremath{\\exists}}",
    "\\DeclareUnicodeCharacter{2208}{\\ensuremath{\\in}}",
    "\\DeclareUnicodeCharacter{2212}{\\ensuremath{-}}",
    "\\DeclareUnicodeCharacter{2260}{\\ensuremath{\\neq}}",
    "\\DeclareUnicodeCharacter{2264}{\\ensuremath{\\leq}}",
    "\\DeclareUnicodeCharacter{2265}{\\ensuremath{\\geq}}",
    "\\usepackage{etoolbox}",
    "\\AtBeginEnvironment{enumerate}{\\raggedright}",
    "\\AtBeginEnvironment{itemize}{\\raggedright}",
    "\\AtBeginDocument{\\raggedbottom\\setlength{\\emergencystretch}{3em}\\tolerance=2000}",
    "\\renewcommand{\\topfraction}{0.92}\\renewcommand{\\bottomfraction}{0.85}\\renewcommand{\\textfraction}{0.06}\\renewcommand{\\floatpagefraction}{0.82}",
    "\\newcounter{fitmathctr}\\newsavebox{\\fitmathbox}\\newcommand{\\fitmath}[1]{\\stepcounter{fitmathctr}\\sbox{\\fitmathbox}{$\\displaystyle #1$}"
    "\\typeout{FITMATH \\thefitmathctr\\space\\the\\wd\\fitmathbox\\space\\the\\linewidth}"
    "\\ifdim\\wd\\fitmathbox>\\linewidth\\resizebox{\\linewidth}{!}{\\usebox{\\fitmathbox}}\\else\\usebox{\\fitmathbox}\\fi}",
    "\\definecolor{linkblue}{RGB}{32,64,96}",
    "\\hypersetup{colorlinks=true,linkcolor=linkblue,urlcolor=linkblue,citecolor=linkblue,"
    "pdftitle={" + TITLE.replace("{", "").replace("}", "") + "},pdfauthor={" + AUTHOR + "}}",
])
t = t.replace("\\usepackage{blindtext} % For demo content only", unicode_decls)
t = t.replace("\\begin{document}", "\\begin{document}\n\\onecolumn", 1)
t = t.replace(
    "\\begin{document}",
    "\\makeatletter\\renewenvironment{abstract}{\\section*{Abstract}\\normalsize"
    "\\setlength{\\parskip}{0.5em}\\setlength{\\parindent}{0pt}}{\\par\\medskip}\\makeatother\n\\begin{document}",
    1,
)
t = t.replace(
    "\\begin{document}",
    "\\makeatletter\\titlespacing*{\\section}{0pc}{2.0ex \\@plus4pt \\@minus2pt}{0.7ex}"
    "\\titlespacing*{\\subsection}{0pc}{1.35ex \\@plus2pt \\@minus1pt}{0.45em}"
    "\\titlespacing*{\\subsubsection}{0pc}{1.0ex \\@plus2pt \\@minus1pt}{0.4em}\\makeatother\n\\begin{document}",
    1,
)
t = t.replace(
    "<PY-RPL:MANUSCRIPT-PREPARATION-BLOCK>",
    "\\begin{manuscriptinfo}\n"
    "The manuscript text and figures are licensed under Creative Commons Attribution 4.0 International (CC BY 4.0); "
    "the accompanying Lean 4 verification library (\\texttt{WavetimeP2}) is archived alongside this preprint for independent inspection and reproduction.\n"
    "\\end{manuscriptinfo}",
)
t = t.replace("\\begin{exauthor}\n<PY-RPL:EXTENDED-AUTHOR-INFO>\n\\end{exauthor}", "")
t = t.replace("\\section*{Bibliography}\n<PY-RPL:BIBLIOGRAPHY>", "")
t = t[:t.index("\\onecolumn\n\\newpage")] + "\\end{document}\n"
(ROOT / "typeset/preprint-template.tex").write_text(t, encoding="utf-8")
print(f"01_MAIN.md: {len(main):,} chars; {nimg} figures, {ntab} tables; template written")
