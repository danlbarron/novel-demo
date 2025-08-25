@echo off

if not exist 'build\' (
  mkdir build
)
pandoc -s novel.md -o build/novel.tex --template=template.tex

if not exist 'output\' (
  mkdir output
)
pandoc -s build/novel.tex -o output/novel.rtf
pdflatex -output-directory output build/novel.tex
