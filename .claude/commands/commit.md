# Análise e organização de commits

## Objetivo

Analise o estado atual do repositório e proponha uma organização lógica, contextual e atômica dos commits, respeitando a convenção adotada pelo projeto.

## 1. Análise do repositório

Execute os seguintes comandos:

- `git status --short`: identifique os arquivos modificados, adicionados, excluídos, renomeados, staged, unstaged e untracked.
- `git diff`: analise as alterações ainda não adicionadas ao staging.
- `git diff --cached`: analise as alterações já adicionadas ao staging.

Inspecione também:

- O conteúdo dos novos arquivos relevantes (untracked).
- O script `scripts/update-changelog.mjs`, para verificar os tipos de commit reconhecidos e as regras de categorização do changelog.
- O histórico recente de commits, quando necessário, para manter a consistência com o padrão adotado pelo projeto.

Caso identifique divergências entre a convenção descrita neste comando e o comportamento do script de changelog, sinalize-as antes de prosseguir.

## 2. Organização dos commits

Com base na análise realizada:

- Sugira quais arquivos ou trechos de arquivos fazem sentido ser adicionados ao staging juntos, agrupando-os por contexto e finalidade.
- Priorize commits atômicos, nos quais cada commit represente uma alteração lógica, coesa e independente, sempre que possível.
- Evite agrupar alterações não relacionadas em um mesmo commit.
- Caso um arquivo contenha alterações pertencentes a contextos diferentes, sugira o staging parcial.
- Considere as dependências entre as alterações para definir a ordem dos commits.
- Preserve as alterações que já estiverem staged e sinalize eventuais conflitos de agrupamento.
- Identifique possíveis arquivos sensíveis, credenciais, arquivos temporários ou artefatos que não deveriam ser versionados.
- Para cada grupo, sugira uma mensagem de commit compatível com `scripts/update-changelog.mjs`.

## 3. Convenção de commits

Utilize a convenção adotada pelo projeto, baseada em Conventional Commits e complementada por tipos personalizados.

### Tipos aceitos

- **feat:** introdução de novas funcionalidades ou recursos. Relacionado ao incremento MINOR do versionamento semântico.
- **fix:** correção de bugs ou comportamentos incorretos. Relacionado ao incremento PATCH do versionamento semântico.
- **docs:** criação, atualização ou remoção de documentação, sem alterações na lógica do código.
- **test:** criação, atualização ou remoção de testes automatizados.
- **build:** alterações no sistema de build, ferramentas de compilação ou dependências do projeto.
- **perf:** alterações destinadas à melhoria de desempenho.
- **style:** alterações de formatação, lint, indentação ou espaçamento, sem modificar a lógica ou o comportamento do código.
- **refactor:** reestruturação do código sem introduzir funcionalidades ou corrigir bugs.
- **chore:** tarefas de manutenção e organização do projeto que não se enquadram nos demais tipos.
- **ci:** alterações relacionadas à integração e à entrega contínuas (CI/CD).
- **raw:** alterações em arquivos de configuração, dados, conjuntos de características (features) ou parâmetros, quando não se enquadrarem em um tipo mais específico.
- **cleanup:** remoção de código comentado, trechos redundantes ou elementos desnecessários, visando melhorar a legibilidade e a manutenibilidade.
- **remove:** exclusão de arquivos, diretórios ou funcionalidades obsoletas ou não utilizadas.
- **init:** commit inicial do projeto.
- **revert:** reversão de um commit anterior.
- **security:** alterações relacionadas à segurança, incluindo correções de vulnerabilidades, falhas de autenticação ou autorização, exposição indevida de dados e hardening de configurações.

### Formato

```text
<tipo>[escopo opcional]: <descrição curta em português>

[corpo opcional]

[rodapé opcional]
```

Exemplo:

```text
docs(metodologia): atualiza os critérios de avaliação experimental
```

### Regras para as mensagens

- Utilize o tipo do commit em inglês, conforme reconhecido pelo script de changelog.
- Utilize o escopo entre parênteses, quando pertinente.
- Escreva a descrição, o corpo e o rodapé em português do Brasil, respeitando a acentuação.
- Utilize descrições curtas, objetivas e preferencialmente no presente do indicativo.
- Evite descrições genéricas ou ambíguas.
- Não finalize a descrição curta com ponto final.
- Utilize o corpo quando houver necessidade de contextualizar a alteração ou justificar uma decisão.
- Sinalize alterações incompatíveis (breaking changes), respeitando as regras do projeto e do script de changelog.

## 4. Apresentação da proposta

Para cada grupo de commit, apresente:

- Número e contexto do grupo.
- Arquivos ou trechos de arquivos envolvidos.
- Resumo das alterações identificadas.
- Justificativa do agrupamento.
- Mensagem de commit sugerida.
- Dependências ou observações, quando aplicável.

Ao final, apresente a ordem recomendada de execução dos commits e sinalize eventuais inconsistências, riscos ou arquivos que não deveriam ser versionados.

## 5. Autorização e execução

Nesta primeira etapa, realize apenas operações de leitura e análise.

Aguarde minha confirmação explícita e individual para cada grupo antes de executar qualquer operação de staging ou commit.

A aprovação de um grupo não implica a aprovação dos demais.

Após a aprovação de um grupo:

1. Verifique se o estado do repositório permanece consistente com a análise realizada.
2. Adicione ao staging exclusivamente os arquivos ou trechos aprovados.
3. Execute `git diff --cached` para validar o conteúdo que será commitado.
4. Certifique-se de que não existem alterações staged não autorizadas.
5. Caso exista alguma divergência, interrompa a execução e solicite confirmação.
6. Realize o commit com a mensagem aprovada.
7. Informe o hash, a mensagem do commit e o estado atualizado do repositório.
8. Aguarde a aprovação do próximo grupo.

Não execute sem autorização explícita:

- `git add .` ou `git add -A`;
- `git push`;
- `git reset`;
- `git restore`;
- `git stash`;
- `git clean`;
- `git rebase`;
- `git commit --amend`;
- alterações, exclusões ou correções automáticas nos arquivos do projeto;
- operações que modifiquem o histórico do repositório.

Não contorne hooks, validações ou mecanismos de segurança do projeto.

Caso ocorra algum erro ou comportamento inesperado, interrompa a execução, informe o ocorrido e aguarde orientação.