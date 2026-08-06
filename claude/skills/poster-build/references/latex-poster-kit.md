# LaTeX A0 poster kit (XeLaTeX + tcbposter)

The proven, reusable scaffold. Copy it, then swap the tokens/blocks. Compile with `xelatex` (twice).
Read only when actually building/editing the `.tex`.

## Preamble: geometry, fonts, tokens, A0 font scaling

```latex
\documentclass{article}
\usepackage[paperwidth=84.1cm,paperheight=118.9cm,margin=1.2cm]{geometry}  % A0 portrait
\usepackage{fontspec}
\setmainfont{Inter}
\newfontfamily\disp{Inter Display}
\newfontfamily\dispbf{Inter Display}[UprightFont={* SemiBold}]
\newfontfamily\jp{Noto Sans CJK JP}          % CJK island (see R6 below)
\usepackage{anyfontsize}
\usepackage[most]{tcolorbox}\tcbuselibrary{poster,skins}
\usepackage{graphicx,qrcode,fontawesome5}
\usepackage{xcolor}
% Use ABSOLUTE paths if the .tex may be compiled from another cwd:
\graphicspath{{figs/}{assets/}{tpl_media/}}

% --- design tokens (one navy + one orange accent; the rest are neutrals) ---
\definecolor{navy}{HTML}{22417F}
\definecolor{orange}{HTML}{C7451A}
\definecolor{orangeL}{HTML}{FF9E63}
\definecolor{ink}{HTML}{20263B}
\definecolor{soft}{HTML}{54606F}
\definecolor{bg}{HTML}{DBE4F2}               % soft PAGE tint behind the white cards

% --- A0 font scaling: `article` caps the size macros; push them up or type is tiny ---
\renewcommand{\normalsize}{\fontsize{28}{36}\selectfont}
\renewcommand{\small}{\fontsize{25}{31}\selectfont}
\renewcommand{\footnotesize}{\fontsize{22}{27}\selectfont}
\renewcommand{\large}{\fontsize{33}{41}\selectfont}
\renewcommand{\Large}{\fontsize{39}{47}\selectfont}
\renewcommand{\LARGE}{\fontsize{50}{58}\selectfont}
\pagestyle{empty}\color{ink}\pagecolor{bg}   % tint the page; cards stay white

% --- inline helpers ---
\newcommand{\hl}[1]{{\dispbf\color{orange}#1}}   % orange highlight
\newcommand{\num}[1]{{\dispbf\color{navy}#1}}    % navy number
```

## The grid

```latex
\begin{document}\normalsize
\begin{tcbposter}[
  poster={columns=6,rows=21,spacing=6mm,showframe=false},
  boxes={enhanced,sharp corners=downhill,arc=4mm,colback=white,colframe=navy!16,boxrule=1pt,
    fonttitle=\dispbf\large,coltitle=white,colbacktitle=navy,toptitle=3.5mm,bottomtitle=3.5mm,
    left=7mm,right=7mm,top=5mm,bottom=5mm,valign=center}]

% place each block with column= span= row= rowspan=  (columns 1-6, rows 1-21):
% \posterbox[<opts>]{name=<id>,column=<c>,span=<w>,row=<r>,rowspan=<h>}{<content>}

\end{tcbposter}
\end{document}
```

`showframe=true` while laying out shows the grid. A navy left-rule per block =
`borderline west={6mm}{0mm}{navy}` (use `orange` on the hero/conclusions).

## Fill-the-block templates (the load-bearing helpers)

A figure alone in a box reads as unfinished. These pair figure + text so blocks fill.

```latex
% figure on TOP, text below (height-capped image)
\newcommand{\figtop}[6]{\posterbox[title={#1},valign=center,borderline west={6mm}{0mm}{navy}]{name=#2,#3}{%
  {\centering\includegraphics[width=0.99\linewidth,height=#4,keepaspectratio]{#5}\par}\vspace{2.5mm}%
  {\raggedright\footnotesize #6\par}}}

% figure LEFT (58%), text RIGHT (40%)
\newcommand{\figside}[6]{\posterbox[title={#1},valign=center,borderline west={6mm}{0mm}{navy}]{name=#2,#3}{%
  \begin{minipage}[c]{0.58\linewidth}\centering\includegraphics[width=\linewidth,height=#4,keepaspectratio]{#5}\end{minipage}\hfill
  \begin{minipage}[c]{0.40\linewidth}\raggedright\footnotesize #6\end{minipage}}}

% HERO: big centred figure on top, 2 bullets below; orange chrome
\newcommand{\herotop}[6]{\posterbox[title={#1},valign=center,colbacktitle=orange,%
  borderline west={6mm}{0mm}{orange}]{name=#2,#3}{%
  {\centering\includegraphics[width=0.99\linewidth,height=#4,keepaspectratio]{#5}\par}\vspace{3mm}%
  {\raggedright\small #6\par}}}

% PAIR: two figures side by side, each with a sub-head + caption
\newcommand{\pairbox}[9]{\posterbox[title={#1},valign=center,borderline west={6mm}{0mm}{navy}]{name=#2,#3}{%
  \begin{minipage}[t]{0.485\linewidth}\centering{\dispbf\normalsize\color{navy}#4}\\[1.5mm]%
    \includegraphics[width=\linewidth,height=126mm,keepaspectratio]{#5}\\[2mm]\raggedright\footnotesize #6\end{minipage}\hfill
  \begin{minipage}[t]{0.485\linewidth}\centering{\dispbf\normalsize\color{navy}#7}\\[1.5mm]%
    \includegraphics[width=\linewidth,height=126mm,keepaspectratio]{#8}\\[2mm]\raggedright\footnotesize #9\end{minipage}}}
```

Usage: `\figside{4\quad Title}{blk}{column=1,span=3,row=14,rowspan=3}{104mm}{fig.png}{caption text}`.

## Figure builder pattern

```python
from pathlib import Path
import matplotlib.pyplot as plt
OUT = Path("figs")                      # absolute path if run from elsewhere
def savefig(fig, name):
    fig.savefig(OUT/name, dpi=300, bbox_inches="tight", facecolor="white", pad_inches=0.06)
    plt.close(fig)
# one function per figure; each reads the project's real CSV(s), builds, then savefig(fig, "fig_x.png").
```

- **300 dpi PNG** is the robust default with XeLaTeX includes. Vector PDF is a sharper alternative:
  save `.pdf`, author at final placement width (matplotlib pt == printed pt), `set_rasterized(True)`
  on dense scatter/heatmap layers only.
- **Full-width banner figures:** build them flat (figsize aspect ~8-10:1) so they fill the band.
- **Shared style:** define the palette hexes once and reuse across every figure so they read as siblings.
- **Never hand-edit a PNG** -- change the builder and re-run.

## Build + verify

```bash
PY=/path/to/env/bin/python
$PY make_figs.py                                   # regen all figures from CSVs
xelatex -interaction=nonstopmode poster.tex        # run TWICE: tcbposter needs 2 passes
xelatex -interaction=nonstopmode poster.tex
pdftoppm -png -r 90 -f 1 -l 1 poster.pdf out       # then READ out-1.png -- actually look at it
pdfinfo  poster.pdf     # Pages: 1 ; Page size 2383.94 x 3370.39 pts  (= A0 841x1189 mm)
pdffonts poster.pdf     # every font emb=yes ; no Type 3
grep -nP '[^\x00-\x7F]' poster.tex | grep -v '\jp' # R6: nothing but the intentional \jp CJK
```

## R6 / CJK

Keep the `.tex` ASCII. Real CJK goes in a font island: `{\jp <cjk here>}` (byline, affiliation,
acknowledgements). The grep above must return nothing. Escape `&`, and watch f-string vs LaTeX brace
collisions when a Python builder emits LaTeX.
