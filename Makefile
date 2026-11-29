.PHONY: all build check clean

all: check

# Packages are provided by TeX Live (see Dockerfile).
build:
	latexmk -pdf -Werror -halt-on-error -interaction=nonstopmode -file-line-error estatuto.tex

check: build
	test -s estatuto.pdf
	pdfinfo estatuto.pdf
	pdftotext estatuto.pdf - | grep -q 'CONSOLIDAÇÃO DO ESTATUTO SOCIAL'

clean:
	latexmk -C estatuto.tex
	rm -f estatuto.synctex.gz
