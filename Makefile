# Atalhos de compilação. Na dúvida, é mais fácil apenas pedir ao Claude Code:
#   "compile meu artigo".
#
#   make          -> gera main.pdf
#   make open     -> gera e abre o PDF (macOS)
#   make clean    -> apaga os arquivos temporários

MAIN = main

pdf:
	tectonic -X compile $(MAIN).tex

open: pdf
	open $(MAIN).pdf

clean:
	rm -f $(MAIN).pdf $(MAIN).aux $(MAIN).bbl $(MAIN).bcf $(MAIN).blg \
	      $(MAIN).log $(MAIN).out $(MAIN).run.xml $(MAIN).toc \
	      $(MAIN).synctex.gz $(MAIN).fls $(MAIN).fdb_latexmk

.PHONY: pdf open clean
