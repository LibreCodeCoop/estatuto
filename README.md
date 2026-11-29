# Estatuto LibreCode

[![Gerar Estatuto em PDF](https://github.com/LibreCodeCoop/estatuto/actions/workflows/build.yml/badge.svg)](https://github.com/LibreCodeCoop/estatuto/actions/workflows/build.yml)

- [Baixar o PDF da última versão publicada](https://github.com/LibreCodeCoop/estatuto/releases/latest/download/estatuto.pdf)
- [Histórico de versões](https://github.com/LibreCodeCoop/estatuto/releases)
- [Compilações e artefatos de CI](https://github.com/LibreCodeCoop/estatuto/actions/workflows/build.yml)

Este repositório preserva o histórico do [projeto original no GitLab](https://gitlab.com/librecodecoop/estatuto).
A versão editável encontra-se em estatuto.tex. A consolidação V6 foi registrada na JUCERJA em 12/06/2024, sob o nº 00006286946 (protocolo 2024/00480500-7).

## Gerar o PDF com Docker Compose

Execute na raiz do repositório:

    docker compose run --build --rm build

O arquivo estatuto.pdf será gerado no diretório do projeto.

## Gerar o PDF localmente

Em Ubuntu 26.04, instale as dependências do Dockerfile:

    sudo apt-get install make latexmk poppler-utils texlive-fonts-extra texlive-lang-polish texlive-lang-portuguese texlive-latex-extra texlive-plain-generic texlive-publishers

Em seguida, execute:

    make

As classes br-lex e mwcls e a fonte Open Sans são instaladas pelo próprio TeX Live, sem downloads manuais de arquivos CTAN. O comando make clean remove os arquivos gerados.

## CI e publicação

O GitHub Actions compila e verifica o PDF em pushes para master, pull requests e tags v*. Cada execução bem-sucedida disponibiliza um artefato para download. Uma tag de versão publicada no repositório também gera uma release pública com o PDF, sem substituir PDFs de versões anteriores.

O Dependabot verifica mensalmente as atualizações das Actions e da imagem Docker.

## Edição local

Utilize um editor LaTeX de sua preferência.
