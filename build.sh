if [ ! -d 'build' ]; then
  mkdir build
fi
pandoc -s novel.md -o build/novel.tex --template=template.tex

if [ ! -d 'output' ]; then
  mkdir output
fi
pandoc -s build/novel.tex -o output/novel.rtf
pdflatex -output-directory output build/novel.tex
