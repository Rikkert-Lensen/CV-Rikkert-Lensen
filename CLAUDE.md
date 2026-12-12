# CV (LaTeX, MaterialCV template)

- Main file: `cv.tex`. Each section lives in its own file: `info_contacts.tex`, `info_experience.tex`,
  `info_interests.tex`, `info_education.tex`, `info_awards.tex`. Icons are in `images/green/`,
  header photo is `images/pic.png`.
- Alternative layout: `cv-professional.tex` (navy, single column, 2 pages). It is self-contained:
  its content is a separate copy, so a content change must be made in both versions unless told otherwise.
- Dutch version: `cv-professional-nl.tex`, a translated copy of `cv-professional.tex` (same layout,
  2 pages). A content change to the professional CV must also be made, in Dutch, in this file.
- The GitHub README shows `CV-Rikkert-Lensen.pdf`, `CV-Rikkert-Lensen-NL.pdf` and `preview/page-*.png`.
  After changing `cv-professional.tex` or `cv-professional-nl.tex`, run `.\update-preview.ps1` so they
  stay in sync before committing.
- Must be compiled with XeLaTeX (fontspec + Roboto). Build: `latexmk` (settings in `.latexmkrc`;
  output goes to `build/cv.pdf`).
- After every edit, rebuild and check `build/cv.log` for errors and overfull boxes, and check the
  page count/layout hasn't broken (the CV is meant to be 2 pages). Fix errors you introduced.
- Distribution is MiKTeX with package auto-install on.
- Keep the existing look and structure: reuse the section macros and colour scheme already used.
- The repo is public on GitHub: don't add personal details (address, birth date, ID numbers)
  unless asked to.
- Don't edit files in `build/`.
