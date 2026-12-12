# CV (LaTeX, MaterialCV template)

- Main file: `cv.tex`. Each section lives in its own file: `info_contacts.tex`, `info_experience.tex`,
  `info_interests.tex`, `info_education.tex`, `info_awards.tex`. Icons are in `images/green/`,
  header photo is `images/pic.png`.
- Must be compiled with XeLaTeX (fontspec + Roboto). Build: `latexmk` (settings in `.latexmkrc`;
  output goes to `build/cv.pdf`).
- After every edit, rebuild and check `build/cv.log` for errors and overfull boxes, and check the
  page count/layout hasn't broken (the CV is meant to be 2 pages). Fix errors you introduced.
- Distribution is MiKTeX with package auto-install on.
- Keep the existing look and structure: reuse the section macros and colour scheme already used.
- The repo is public on GitHub: don't add personal details (address, birth date, ID numbers)
  unless asked to.
- Don't edit files in `build/`.
