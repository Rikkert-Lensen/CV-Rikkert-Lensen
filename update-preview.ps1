# Rebuilds the professional CV and refreshes the files shown on GitHub:
#   CV-Rikkert-Lensen.pdf      - the PDF linked from the README
#   CV-Rikkert-Lensen-NL.pdf   - the Dutch version, also linked from the README
#   preview/page-1.png, ...    - page images shown in the README
# Run from the repository root:  .\update-preview.ps1

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

latexmk cv-professional.tex
if ($LASTEXITCODE -ne 0) { throw "LaTeX build failed, see build/cv-professional.log" }
latexmk cv-professional-nl.tex
if ($LASTEXITCODE -ne 0) { throw "LaTeX build failed, see build/cv-professional-nl.log" }

Copy-Item build/cv-professional.pdf CV-Rikkert-Lensen.pdf -Force
Copy-Item build/cv-professional-nl.pdf CV-Rikkert-Lensen-NL.pdf -Force

New-Item -ItemType Directory -Force preview | Out-Null
Remove-Item preview/page-*.png -ErrorAction SilentlyContinue
# mgs = Ghostscript shipped with MiKTeX
mgs -q -dSAFER -sDEVICE=png16m -r150 -dTextAlphaBits=4 -dGraphicsAlphaBits=4 `
    -o preview/page-%d.png CV-Rikkert-Lensen.pdf
if ($LASTEXITCODE -ne 0) { throw "Rendering the preview images failed" }

Get-ChildItem preview/page-*.png | ForEach-Object { "Wrote $($_.Name)" }
