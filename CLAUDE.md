# CLAUDE.md

Especificação do ambiente para o Claude Code (claude.ai/code) neste repositório.

## Visão geral

Template LaTeX para a redação de artigos dos programas Post-Baccalaureate do
STAR Research Institute. Documento principal: `main.tex`, que gera `main.pdf`.

## Diretrizes de trabalho

- Responda no idioma utilizado pelo usuário, em registro técnico e objetivo.
- Após qualquer alteração no documento, **compile** e confirme que `main.pdf`
  foi gerado sem erros antes de concluir. Em caso de erro, corrija e recompile.
- Não presuma o nível de familiaridade do usuário com LaTeX; seja preciso e
  evite tanto jargão desnecessário quanto explicações condescendentes.
- Ao atualizar o layout do template (cores, fontes, estrutura de seções),
  regenere também `template-preview.pdf` (compile e copie `main.pdf` sobre ele).

## Compilação

O motor de compilação é o **Tectonic** — binário autocontido que descarrega
automaticamente os pacotes necessários, dispensando uma distribuição TeX
completa e o `biber`.

1. Verificar a instalação: `command -v tectonic`
2. Instalar, se necessário:
   - macOS: `brew install tectonic`
   - Windows: `winget install TectonicProject.Tectonic`
   - Linux/macOS (alternativa): `curl --proto '=https' --tlsv1.2 -fsSL https://drop-sh.fullyjustified.net | sh`
3. Compilar: `tectonic -X compile main.tex` → gera `main.pdf`.

A primeira compilação descarrega pacotes e fontes (requer internet); as
seguintes usam o cache local. Atalhos no `Makefile`: `make`, `make open`
(macOS), `make clean`. O repositório também compila com distribuições TeX
completas via `latexmk -pdf main.tex`.

## Restrições do template

- A bibliografia usa **biblatex com backend `bibtex`**, configurado no topo de
  `main.tex` (`\PassOptionsToPackage{backend=bibtex}{biblatex}`). **Não alterar
  para `biber`** — o backend BibTeX é o que permite a compilação leve com o
  Tectonic.
- Não remover nem renomear `cup-journal.cls` ou `figures/star-logo.png`.
- Imagens ficam em `figures/`; com `\graphicspath{{figures/}}` definido, o
  `\includegraphics` recebe apenas o nome do arquivo.
- A classe `cup-journal.cls` já está customizada (rótulo de tipo de artigo
  removido; nome do periódico = "STAR Research Institute"). Preferir ajustes em
  `main.tex` a alterações na classe.

## Erros comuns

| Mensagem | Causa | Ação |
|---|---|---|
| `Citation 'xxx' undefined` | entrada ausente em `references.bib` ou compilação incompleta | verificar a entrada e recompilar |
| `File 'imagem' not found` | imagem fora de `figures/` ou nome incorreto | conferir caminho e nome |
| `Undefined control sequence` | comando inexistente ou pacote ausente | corrigir ou adicionar `\usepackage{...}` |
| `Missing $ inserted` | matemática fora do modo apropriado | delimitar com `$ ... $` |
| Avisos `Overfull \hbox` / `endnotes.sty` | espaçamento/cosmético | não impeditivo; o PDF é gerado |

Avisos (`warning`) não impedem a geração do PDF; apenas erros (`error`) o fazem.

## Estrutura

```
main.tex              Documento principal (manuscrito).
references.bib        Base bibliográfica (BibTeX).
cup-journal.cls       Classe de documento (layout STAR). Alterar apenas se necessário.
figures/              Imagens (logotipo + figuras do documento).
README.md             Documentação do repositório.
Makefile              Atalhos de compilação.
template-preview.pdf  Exemplo compilado (versionado). Regenerar após mudanças de layout.
```
