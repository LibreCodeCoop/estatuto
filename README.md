Sugestão: Use a extensão LaTeX para o Codium

Sugestão: Criar Makefile com 2 ações: make e clean

```bash
apt install texlive-fonts-extra

wget http://mirrors.ctan.org/macros/latex/contrib/mwcls.zip -O mwcls.zip
unzip mwcls.zip
rm mwcls.zip
cd mwcls
latex mwcls.ins
cd ../
ln -s mwcls/mwbk10.clo .
ln -s mwcls/mwbk.cls .

wget http://mirrors.ctan.org/macros/latex/contrib/br-lex.zip -O br-lex.zip
unzip br-lex.zip
rm br-lex.zip
ln -s br-lex/br-lex.cls .
```