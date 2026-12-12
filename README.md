# CV – Rikkert Lensen

Mechatronics & Robotics Engineer · MSc Systems and Control (TU/e)

**[Download the PDF](CV-Rikkert-Lensen.pdf)** · **[Nederlandse versie (PDF)](CV-Rikkert-Lensen-NL.pdf)**

<p align="center">
  <a href="CV-Rikkert-Lensen.pdf"><img src="preview/page-1.png" width="49%" alt="CV page 1"></a>
  <a href="CV-Rikkert-Lensen.pdf"><img src="preview/page-2.png" width="49%" alt="CV page 2"></a>
</p>

## About this repository

The CV is written in LaTeX and compiled with XeLaTeX.

| File | What it is |
| --- | --- |
| `cv-professional.tex` | Main CV (the version shown above) |
| `cv-professional-nl.tex` | Dutch translation of the main CV |
| `cv.tex` + `info_*.tex` | Earlier design, based on the MaterialCV template |
| `CV-Rikkert-Lensen.pdf`, `CV-Rikkert-Lensen-NL.pdf`, `preview/` | Built PDFs and page images shown in this README |
| `update-preview.ps1` | Rebuilds both PDFs and refreshes the preview images |

### Building

Requires a TeX distribution with XeLaTeX and `latexmk` (e.g. MiKTeX) and the `roboto` and
`fontawesome5` packages.

```powershell
latexmk                # builds both versions into build/
.\update-preview.ps1   # rebuilds the main CV and refreshes the PDF + images in this README
```

## Credits

The earlier design (`cv.tex`) is based on [MaterialCV](https://github.com/amng/MaterialCv) by
Artur Gomes (MIT License, see `LICENSE.txt`). Icons in `images/green/` are from the
[Elegant Font](http://www.flaticon.com/packs/elegant-font) icon set.
