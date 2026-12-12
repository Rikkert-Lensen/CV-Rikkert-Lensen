# Build with XeLaTeX (needed for fontspec/Roboto); auxiliary files go in build/
$pdf_mode = 5;
$out_dir = 'build';
$xelatex = 'xelatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
@default_files = ('cv.tex', 'cv-professional.tex', 'cv-professional-nl.tex');
