# Template de Artigo — STAR Research Institute

Template LaTeX para a redação de artigos no âmbito dos programas
Post-Baccalaureate do STAR Research Institute. O repositório fornece a classe de
documento, a estrutura de arquivos e um exemplo funcional, de modo que o autor se
concentre no conteúdo do trabalho.

O arquivo `main.tex` contém um artigo de demonstração — com resumo, seções,
equação, figura, tabela e citações — que ilustra o resultado final e deve ser
substituído pelo texto do autor.

## Sumário

1. [Requisitos](#1-requisitos)
2. [Compilação](#2-compilação)
3. [Estrutura do repositório](#3-estrutura-do-repositório)
4. [Metadados do artigo](#4-metadados-do-artigo)
5. [Redação do conteúdo](#5-redação-do-conteúdo)
6. [Bibliografia](#6-bibliografia)
7. [Citações](#7-citações)
8. [Figuras](#8-figuras)
9. [Tabelas](#9-tabelas)
10. [Equações](#10-equações)
11. [Suporte ao Claude Code](#11-suporte-ao-claude-code)
12. [Resolução de problemas](#12-resolução-de-problemas)
13. [Lista de verificação](#13-lista-de-verificação)

---

## 1. Requisitos

A compilação utiliza o **Tectonic**, um motor LaTeX autocontido que resolve e
descarrega automaticamente os pacotes necessários, dispensando a instalação de
uma distribuição TeX completa. Instalação:

| Sistema | Comando |
|---|---|
| macOS | `brew install tectonic` |
| Windows | `winget install TectonicProject.Tectonic` |
| Linux / macOS (alternativa) | `curl --proto '=https' --tlsv1.2 -fsSL https://drop-sh.fullyjustified.net \| sh` |

O repositório também é compatível com distribuições TeX completas (TeX Live,
MacTeX), bastando substituir o comando de compilação por
`latexmk -pdf main.tex`.

## 2. Compilação

```bash
tectonic -X compile main.tex
```

O comando gera `main.pdf` no diretório do projeto. A primeira execução descarrega
pacotes e fontes (requer conexão com a internet); as execuções seguintes
utilizam o cache local. O arquivo `template-preview.pdf` registra a aparência
esperada do documento.

Atalhos disponíveis no `Makefile`: `make` (compila), `make open` (compila e abre
o PDF, em macOS) e `make clean` (remove arquivos intermediários).

## 3. Estrutura do repositório

| Arquivo | Descrição |
|---|---|
| `main.tex` | Documento principal; onde o artigo é redigido. |
| `references.bib` | Base bibliográfica em formato BibTeX. |
| `figures/` | Imagens do documento, incluindo o logotipo institucional. |
| `cup-journal.cls` | Classe de documento (layout e formatação). |
| `template-preview.pdf` | Exemplo compilado do documento. |
| `Makefile` | Atalhos de compilação. |
| `CLAUDE.md` | Especificação do ambiente para o Claude Code. |

A classe `cup-journal.cls` já está configurada para a identidade do STAR Research
Institute e, em condições normais, não requer alterações.

## 4. Metadados do artigo

Os metadados — título, autores, afiliações e palavras-chave — são definidos no
preâmbulo de `main.tex`. As linhas a ajustar estão sinalizadas com o marcador
`% <-- EDIT`:

```latex
\title{Write Your Paper Title Here}

\author{Student Full Name}
\affiliation{Post-Baccalaureate Fellow, STAR Research Institute, Cary, NC, United States}
\email[Student Full Name]{student.name@example.com}

\author{Advisor Full Name}
\affiliation{Faculty Advisor, STAR Research Institute, Cary, NC, United States}
\email[Advisor Full Name]{advisor.name@example.com}

\keywords{research methods, machine learning, reproducibility, data science}
```

No comando `\email[Nome]{endereço}`, o texto entre colchetes deve coincidir com o
nome informado no respectivo `\author{...}`. O resumo é delimitado pelo ambiente
`\begin{abstract} ... \end{abstract}`.

## 5. Redação do conteúdo

O corpo do texto utiliza a marcação padrão do LaTeX:

| Elemento | Marcação |
|---|---|
| Seção | `\section{Título}` |
| Subseção | `\subsection{Título}` |
| Negrito | `\textbf{texto}` |
| Itálico | `\emph{texto}` |
| Novo parágrafo | uma linha em branco entre os blocos de texto |
| Lista não ordenada | `\begin{itemize} \item ... \end{itemize}` |
| Lista ordenada | `\begin{enumerate} \item ... \end{enumerate}` |

Os caracteres `% & _ # $` têm função reservada na linguagem e devem ser escapados
com barra invertida (`\% \& \_ \# \$`) quando usados como texto literal.

## 6. Bibliografia

As referências são mantidas em `references.bib`, no formato BibTeX, com uma
entrada por fonte. Estrutura de uma entrada:

```
@article{vaswani2017,        % @TIPO{CHAVE,
  author  = {Vaswani, Ashish and Shazeer, Noam},
  title   = {Attention Is All You Need},
  journal = {Advances in Neural Information Processing Systems},
  year    = {2017},
}
```

- **Chave** (`vaswani2017`): identificador usado para citar a fonte no texto.
  Recomenda-se um padrão consistente, como `sobrenome+ano`, sem espaços.
- **Campos** (`author`, `title`, `year`, ...): descrevem a fonte. Autores são
  separados pela conjunção `and`.

Entradas BibTeX podem ser obtidas diretamente das principais bases (Google
Scholar: opção *Citar* → *BibTeX*) ou geradas a partir do DOI (por exemplo, em
`https://doi2bib.org`). Tipos de entrada mais frequentes:

| Tipo | Aplicação |
|---|---|
| `@article` | artigo de periódico ou de evento |
| `@book` | livro |
| `@inproceedings` | trabalho publicado em anais |
| `@incollection` | capítulo de livro |
| `@online` | recurso eletrônico (requer `url` e `urldate`) |
| `@misc` | demais tipos (relatórios, conjuntos de dados, etc.) |

O arquivo `references.bib` inclui um exemplo de cada tipo principal.

## 7. Citações

O estilo bibliográfico adotado é **Chicago (autor-data)**. A citação é feita pela
chave da entrada:

| Comando | Resultado |
|---|---|
| `\autocite{vaswani2017}` | (Vaswani et al. 2017) |
| `\parencite{he2016}` | (He et al. 2016) |
| `\textcite{geron2022}` | Géron (2022) |
| `\autocite[p.~5]{geron2022}` | (Géron 2022, p. 5) |
| `\autocite{vaswani2017,he2016}` | (Vaswani et al. 2017; He et al. 2016) |

Recomendações de uso:

- `\textcite` quando o autor integra a frase ("Géron (2022) demonstra que...").
- `\autocite` ou `\parencite` para citações entre parênteses ao final do período.
- Localização específica indicada entre colchetes: `\autocite[p.~10]{chave}`.
- Múltiplas fontes separadas por vírgula: `\autocite{chave1,chave2}`.

A lista de referências é gerada automaticamente por `\printbibliography` e inclui
apenas as fontes efetivamente citadas no texto. O estilo de citação pode ser
adaptado a outras normas (ABNT, numérico) conforme a exigência do programa.

## 8. Figuras

Os arquivos de imagem devem ser colocados em `figures/`. Em razão da diretiva
`\graphicspath{{figures/}}`, basta indicar o nome do arquivo:

```latex
\begin{figure}[hbt!]
  \centering
  \includegraphics[width=0.9\linewidth]{nome-da-imagem.png}
  \caption{Descrição da figura.}
  \label{fig:identificador}
\end{figure}
```

A referência no texto é feita com `Figure~\ref{fig:identificador}`. O parâmetro
`width` controla a largura em relação à coluna.

## 9. Tabelas

```latex
\begin{table}[hbt!]
  \centering
  \caption{Descrição da tabela.}
  \label{tab:identificador}
  \begin{tabular}{lcc}     % l, c, r definem o alinhamento de cada coluna
    \toprule
    Modelo        & Acurácia & F1   \\
    \midrule
    Baseline      & 0.81     & 0.79 \\
    Nosso método  & 0.92     & 0.90 \\
    \bottomrule
  \end{tabular}
\end{table}
```

As colunas são separadas por `&` e cada linha termina com `\\`. A referência no
texto é feita com `Table~\ref{tab:identificador}`.

## 10. Equações

- Em linha: `$E = mc^2$`.
- Em destaque, numerada:

```latex
\begin{equation}\label{eq:identificador}
  \hat{y} = \sigma\!\left(\mathbf{w}^\top \mathbf{x} + b\right)
\end{equation}
```

A referência no texto é feita com `Equation~\ref{eq:identificador}`.

## 11. Suporte ao Claude Code

O repositório inclui o arquivo `CLAUDE.md`, que descreve o ambiente e os
procedimentos de compilação para o Claude Code. Quando utilizado, o assistente
pode automatizar a compilação, atualizar a bibliografia e diagnosticar erros. O
uso de assistentes é opcional: todos os comandos descritos neste documento podem
ser executados diretamente.

## 12. Resolução de problemas

| Mensagem | Causa provável | Solução |
|---|---|---|
| `Citation 'xxx' undefined` | entrada ausente em `references.bib` ou compilação incompleta | verificar a entrada e recompilar |
| `File 'imagem' not found` | arquivo fora de `figures/` ou nome incorreto | conferir o caminho e o nome do arquivo |
| `Undefined control sequence` | comando inexistente ou pacote não carregado | corrigir o comando ou adicionar o `\usepackage` |
| `Missing $ inserted` | expressão matemática fora do modo apropriado | delimitar com `$ ... $` |
| `Overfull \hbox` e avisos correlatos | ajustes de espaçamento | aviso não impeditivo; o PDF é gerado normalmente |

Mensagens de **aviso** (`warning`) não impedem a geração do PDF; apenas
**erros** (`error`) interrompem a compilação.

## 13. Lista de verificação

- [ ] Título, autores, afiliações, e-mails e palavras-chave preenchidos.
- [ ] Resumo redigido.
- [ ] Seções com conteúdo definitivo (texto de demonstração removido).
- [ ] Figuras e tabelas legendadas e referenciadas no texto.
- [ ] Fontes registradas em `references.bib` e citadas no texto.
- [ ] Compilação concluída sem erros.
- [ ] Revisão integral do `main.pdf`.
