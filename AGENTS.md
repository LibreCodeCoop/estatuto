# Instruções para agentes

## Finalidade do repositório

Este é o repositório público do Estatuto Social da LibreCode. O arquivo estatuto.tex é a fonte editável; o PDF distribuído aos cooperados é gerado automaticamente e publicado nas releases do GitHub. A branch principal é master. O histórico anterior à migração está preservado no Git.

## Integridade do Estatuto

- O Estatuto registrado e as atas das assembleias são as referências documentais; o código-fonte do repositório não substitui o documento arquivado na Junta Comercial.
- Antes de alterar o texto normativo, confira a versão registrada no acervo administrativo da LibreCode (Nextcloud, Conselho Administrativo/Estatuto), as atas correspondentes e eventuais reformas posteriores. A V6 foi aprovada em 15/03/2024 e registrada na JUCERJA em 12/06/2024, sob o nº 00006286946, protocolo 2024/00480500-7.
- Não presuma que a última tag ou o último commit correspondem à última redação registrada. Se não houver acesso à fonte documental necessária, informe a limitação e não invente alterações.
- Distinga correção de transcrição, ajuste de formatação e reforma estatutária. Não acrescente, suprima ou reinterprete dispositivos, nem corrija ambiguidades do documento oficial por iniciativa própria.
- Preserve a estrutura e a numeração dos artigos, parágrafos, incisos e alíneas, bem como referências cruzadas, datas e redação. Utilize os comandos da classe br-lex já adotados no arquivo.
- Se houver divergência entre a ata e a consolidação registrada, registre a inconsistência no PR e solicite revisão humana/jurídica. Não trate a publicação do código como aprovação de uma reforma nem altere o documento registrado.
- O repositório é público. Não publique atas integrais, documentos assinados, identificadores pessoais, informações internas ou credenciais. Ao encontrar dados pessoais já existentes, sinalize-os para avaliação sem os reproduzir desnecessariamente.

## Compilação e validação

O ambiente de referência é definido no Dockerfile (Ubuntu 26.04 e TeX Live). As dependências br-lex, mwcls e Open Sans são fornecidas pelos pacotes da distribuição, sem downloads avulsos do CTAN.

Na raiz do projeto, use:

    docker compose run --build --rm build

Com as dependências do Dockerfile instaladas localmente, use:

    make

O Makefile executa latexmk com interrupção em caso de erro e valida a existência e o conteúdo básico de estatuto.pdf com Poppler. Para limpar os arquivos gerados, use make clean. Não versione PDFs gerados ou arquivos intermediários.

Para mudanças no texto ou na apresentação do Estatuto:

1. Confira git diff --check e revise o diff com a documentação de referência.
2. Compile o PDF completo; não ignore falhas de compilação.
3. Examine o PDF resultante, inclusive numeração, referências, texto extraído e possíveis problemas de paginação ou caracteres. Compare com a versão anterior e, quando aplicável, com o documento registrado. A checagem básica do Makefile não substitui essa conferência.
4. Para alterações exclusivamente técnicas, confirme que estatuto.tex permanece inalterado.

## GitHub, CI e releases

- Trabalhe em uma branch específica e abra um pull request para master. Faça commits pequenos e com mensagens claras em português. Não faça merge ou publique uma nova versão sem autorização.
- No PR, explique a finalidade da mudança, identifique os dispositivos afetados e suas fontes quando houver alterações normativas, descreva as validações realmente executadas e sinalize divergências ou pendências.
- O workflow .github/workflows/build.yml compila o PDF em pushes para master, pull requests e tags v*, e permite execução manual. O job build disponibiliza estatuto.pdf como artefato; o job release publica o PDF de uma tag em uma release.
- Não confunda um artefato de CI com a versão publicada para os cooperados. Confirme a conclusão dos checks e a existência do arquivo na release antes de declarar uma publicação concluída.
- Preserve as tags e os PDFs das versões já publicadas. Uma nova tag de versão deve identificar uma redação devidamente conferida e autorizada; não mova tags publicadas nem sobrescreva arquivos de releases anteriores.
- Mantenha as Actions fixadas por SHA, as permissões do workflow mínimas e o Dependabot configurado. Ao atualizar dependências, valide a compilação e a equivalência do texto gerado.

## Comunicação aos cooperados

O README.md é destinado a pessoas não técnicas. Mantenha-o curto, em português, com o link direto para o PDF da última release e o acesso ao histórico de versões. Não coloque instruções de Git, Docker, LaTeX ou CI no README; mantenha essas orientações neste arquivo. Não fixe datas ou números de versão no README que precisem ser atualizados a cada reforma.
