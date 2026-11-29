.PHONY: all build check clean

all: check

# Packages are provided by TeX Live (see Dockerfile).
build:
	latexmk -pdf -Werror -halt-on-error -interaction=nonstopmode -file-line-error estatuto.tex

check: build
	test -s estatuto.pdf
	test -s estatuto.log
	@if grep -E 'Overfull \\[hv]box' estatuto.log; then echo "Estouro de caixa no PDF"; exit 1; fi
	pdfinfo estatuto.pdf
	pdftotext estatuto.pdf - | grep -q 'CONSOLIDAÇÃO DO ESTATUTO SOCIAL'

clean:
	latexmk -C estatuto.tex
	rm -f estatuto.synctex.gz
