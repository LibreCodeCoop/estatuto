Sugestão: Use a extensão LaTeX para o Codium

## Gerar o PDF local

Instale as dependências que estão descritas no Makefile ou no Dockerfile e depois execute o comando make na raiz do estatuto.

## Gerar o PDF usando Docker

```
docker build . -t latex
docker run -it --rm -v $PWD:/latex latex sh -c "make"
```

## Gerar o PDF usando docker-compose

```
docker-compose up
```