.PHONY: all build check clean

all: build check

# Packages are provided by TeX Live (see Dockerfile).
build:
	latexmk -pdf -halt-on-error -interaction=nonstopmode -file-line-error estatuto.tex

check:
	test -s estatuto.pdf
	pdfinfo estatuto.pdf
	pdftotext estatuto.pdf - | grep -q 'CONSOLIDAÇÃO DO ESTATUTO SOCIAL'

clean:
	latexmk -C estatuto.tex
	rm -f estatuto.synctex.gz
