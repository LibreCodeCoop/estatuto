# Instruções para agentes

## Finalidade do repositório

Este é o repositório público do Estatuto Social da LibreCode. O arquivo estatuto.tex é a fonte editável; o PDF distribuído aos cooperados é gerado automaticamente e publicado nas releases do GitHub. A branch principal é master. O histórico anterior à migração está preservado no Git.

## Integridade do Estatuto

- Altere o texto estatutário somente com respaldo na documentação aprovada pela cooperativa. Em caso de divergência ou dúvida, solicite revisão humana.
- Preserve a redação, a numeração dos dispositivos e as referências cruzadas. Utilize os comandos da classe br-lex já adotados no arquivo.
- Preserve a estrutura do documento aprovado. Não acrescente sumário, seções ou outros elementos ao PDF sem autorização expressa.
- Use rótulos semânticos após os dispositivos e títulos (prefixos art:, par:, ali:, chap: e sec:). Para artigos e parágrafos, use `\refordinal{...}`; para alíneas, capítulos e seções, use `\ref{...}`. Não fixe os números das referências internas; preserve as referências a legislação externa.
- Use os comandos nativos de dispositivos e contadores de enumeração, inclusive `\paragrafounico` e `\alinea` após z. As adaptações de formatação e numeração estão em estatuto-estrutura.sty.
- Não publique documentos internos, dados pessoais ou credenciais neste repositório público.

## Compilação e validação

O ambiente de referência é definido no Dockerfile (Ubuntu 26.04 e TeX Live). As dependências br-lex, mwcls e Open Sans são fornecidas pelos pacotes da distribuição, sem downloads avulsos do CTAN.

Na raiz do projeto, use:

    docker compose run --build --rm build

Com as dependências do Dockerfile instaladas localmente, use:

    make

O Makefile executa latexmk com interrupção em caso de erro e falha se restarem referências indefinidas ou duplicadas após as recompilações. Também rejeita avisos de estouro horizontal ou vertical no log final e valida a existência e o conteúdo básico de estatuto.pdf com Poppler. Para limpar os arquivos gerados, use make clean. Não versione PDFs gerados ou arquivos intermediários.

Para mudanças no texto ou na apresentação do Estatuto:

1. Confira git diff --check e revise o diff com a documentação de referência.
2. Compile o PDF completo; não ignore falhas de compilação.
3. Examine o PDF resultante, inclusive numeração, referências, texto extraído e possíveis problemas de paginação ou caracteres. Compare com a versão anterior e, quando aplicável, com o documento registrado. A checagem básica do Makefile não substitui essa conferência.
4. Para alterações exclusivamente técnicas, confirme que a redação e a numeração exibidas permanecem inalteradas.

## GitHub, CI e releases

- Trabalhe em uma branch específica e abra um pull request para master. Faça commits pequenos e com mensagens claras em português. Não faça merge ou publique uma nova versão sem autorização.
- No PR, explique a finalidade da mudança, identifique os dispositivos afetados e suas fontes quando houver alterações normativas, descreva as validações realmente executadas e sinalize divergências ou pendências.
- O workflow .github/workflows/build.yml compila o PDF em pushes para master, pull requests e tags v*, e permite execução manual. O job build disponibiliza estatuto.pdf como artefato; o job release publica o PDF de uma tag em uma release.
- Em PRs, o PDF é disponibilizado diretamente, sem ZIP, no resumo da execução e em um comentário automático atualizado pelo job preview-comment (PRs da própria organização com token de escrita). PRs de forks ou do Dependabot têm acesso pelo resumo da execução. As prévias exigem login no GitHub, expiram conforme a retenção dos artefatos e não são releases oficiais.
- Não confunda um artefato de CI com a versão publicada para os cooperados. Confirme a conclusão dos checks e a existência do arquivo na release antes de declarar uma publicação concluída.
- Preserve as tags e os PDFs das versões já publicadas. Uma nova tag de versão deve identificar uma redação devidamente conferida e autorizada; não mova tags publicadas nem sobrescreva arquivos de releases anteriores.
- Mantenha as Actions fixadas por SHA, as permissões do workflow mínimas e o Dependabot configurado. Ao atualizar dependências, valide a compilação e a equivalência do texto gerado.

## Comunicação aos cooperados

O README.md é destinado a pessoas não técnicas. Mantenha-o curto, em português, com o link direto para o PDF da última release e o acesso ao histórico de versões. Não coloque instruções de Git, Docker, LaTeX ou CI no README; mantenha essas orientações neste arquivo. Não fixe datas ou números de versão no README que precisem ser atualizados a cada reforma.
