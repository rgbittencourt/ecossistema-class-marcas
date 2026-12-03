# Política de privacidade, retenção e recuperação do Ecossistema Class

**Versão da minuta:** 0.1  
**Data:** 3 de dezembro de 2026  
**Responsável pela proposta:** Prof. Rogério Bittencourt · INOVALAB — IFSC  
**Situação:** proposta técnica para homologação; depende de aprovação institucional antes do uso em produção

## 1. Finalidade

Esta minuta organiza quais dados o Ecossistema Class trata, por que são necessários, quem pode acessá-los, por quanto tempo devem permanecer disponíveis e como devem ser excluídos ou recuperados.

Ela não define sozinha a base legal aplicável ao IFSC, não substitui análise institucional de proteção de dados e não autoriza coleta nova. Prazos acadêmicos oficiais, guarda de notas e atendimento a estudantes devem ser confirmados pelo controlador institucional antes da produção.

A proposta segue os princípios de finalidade, adequação, necessidade, transparência, segurança, prevenção e prestação de contas previstos na [Lei Geral de Proteção de Dados Pessoais](https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709compilado.htm). A ANPD esclarece que a LGPD não determina um prazo único de retenção: a duração depende da finalidade e das circunstâncias do tratamento. Consulte as [perguntas frequentes da ANPD](https://www.gov.br/anpd/pt-br/acesso-a-informacao/perguntas-frequentes) e o [guia de segurança da informação](https://www.gov.br/anpd/pt-br/assuntos/noticias/anpd-publica-guia-de-seguranca-para-agentes-de-tratamento-de-pequeno-porte).

## 2. Princípios operacionais

1. coletar somente o necessário para uma finalidade declarada;
2. não usar conteúdo privado do estudante para finalidade diferente sem nova decisão;
3. separar identificação, conteúdo privado, indicadores e evidências avaliativas;
4. conceder acesso pelo menor privilégio necessário;
5. permitir correção, exportação e exclusão quando aplicável;
6. registrar decisões administrativas sem registrar segredos ou conteúdo pedagógico privado;
7. manter cópias de segurança por prazo limitado e testar restauração;
8. não armazenar dados pessoais, segredos ou backups em GitHub Pages ou repositórios Git;
9. suspender qualquer ampliação de coleta até existir finalidade, responsável e prazo definidos;
10. documentar exceções e aprová-las antes da implantação.

## 3. Inventário atual

| Componente | Dados atuais | Finalidade | Acesso atual | Situação |
|---|---|---|---|---|
| ClassClavis | nome, e-mail normalizado, instituição, câmpus, papéis e situação | identificar pessoas e calcular autorizações | proprietário e rotas administrativas protegidas | implementado em homologação |
| ClassClavis | licenças, direitos, convites, identidades externas pseudonimizadas e autorizações | conceder, limitar e revogar acesso | proprietário; aplicações recebem somente a decisão necessária | implementado em homologação |
| ClassClavis | hashes de códigos e sessões, tentativas, expiração e identificadores de entrega de e-mail | autenticação de uso único e prevenção de abuso | servidor e proprietário para situação operacional | implementado em homologação |
| ClassClavis | eventos de auditoria, decisão, motivo, recurso e data | segurança, prestação de contas e diagnóstico | proprietário | implementado em homologação |
| ClassNotlibro | destaques, comentários, post-its e desenhos | caderno privado do estudante | próprio estudante autenticado pelo LTI | implementado em homologação |
| ClassNotlibro | emissor LTI, identificadores opacos de usuário, curso e atividade | separar corretamente cada caderno | servidor; pseudônimo em relatórios quando o Moodle não compartilha nome | implementado em homologação |
| ClassNotlibro | sessões, tempo ativo estimado e eventos de interação | acompanhamento pedagógico agregado | docente da própria turma por papel LTI | piloto implementado |
| ClassNotlibro | nome compartilhado pelo Moodle, quando presente | identificar o estudante no relatório autorizado | docente da própria turma | depende do lançamento LTI |
| Navegador do estudante | cópia local do caderno, operações pendentes e eventos ainda não sincronizados | funcionamento e sincronização entre dispositivos | próprio navegador | implementado |
| ClassSaga | indicadores autorizados, sem texto privado | trajetórias e relatórios | ainda não implantado neste fluxo | não iniciar coleta |
| ClassGradus | evidências avaliativas explicitamente definidas | avaliação e notas | ainda não implantado neste fluxo | não iniciar coleta |

O ClassClavis não possui campos para comentários, post-its ou escrita manuscrita. O ClassNotlibro mantém o texto privado no estado individual; relatórios exibem contagens, localização pedagógica e eventos, mas não o texto interno das anotações e post-its.

## 4. Classificação

| Classe | Exemplos | Regra principal |
|---|---|---|
| Público | nomes e descrições das ferramentas, versões, manuais | pode ser publicado |
| Administrativo | instituições, câmpus, licenças e situação de acesso | acesso restrito e auditado |
| Identificação pessoal | nome, e-mail e identificadores LTI | minimizar, proteger e corrigir quando necessário |
| Conteúdo privado | comentários, post-its e desenhos do estudante | somente o titular; não integrar automaticamente a relatórios |
| Indicador pedagógico | sessões, tempo ativo estimado, contagens e tipos de evento | acesso docente limitado à turma e finalidade informada |
| Evidência avaliativa | resposta ou produção escolhida para avaliação | não coletar antes de regra específica do ClassGradus |
| Segredo | chaves, tokens, códigos e cookies de sessão | nunca registrar em auditoria, documentação, URL ou Git |

## 5. Prazos propostos para a homologação

Os prazos abaixo são limites operacionais da homologação e devem ser revistos antes da produção.

| Dado | Prazo proposto | Destino ao final |
|---|---:|---|
| desafio de login do proprietário | 30 dias após uso, substituição ou vencimento | excluir registro técnico; manter somente evento mínimo de auditoria |
| sessão administrativa encerrada ou vencida | 90 dias | excluir hash e registro de sessão |
| convite encerrado e autorização pessoal vencida ou revogada | 180 dias | excluir segredo e dados de entrega; preservar decisão mínima na auditoria |
| identificador da mensagem enviada pelo provedor | 180 dias | excluir quando não houver investigação aberta |
| licenças, direitos e vínculos revogados | durante a homologação e até 180 dias após seu encerramento | exportar decisão necessária e excluir ou anonimizar registros não obrigatórios |
| auditoria do ClassClavis | 12 meses | excluir ou agregar eventos sem identificação, salvo investigação ou obrigação aprovada |
| caderno privado do estudante | período letivo ativo mais 180 dias | oferecer exportação quando aplicável e excluir estado remoto e operações relacionadas |
| eventos detalhados do ClassNotlibro | período letivo ativo mais 180 dias | excluir detalhe; conservar somente agregado anonimizado se houver finalidade aprovada |
| cópia local do navegador | até exclusão pelo estudante ou limpeza institucional do dispositivo | limpar chaves locais e operações pendentes |
| marcações de exclusão e versões antigas de sincronização | 90 dias após a última sincronização confirmada | compactar definitivamente |
| backup operacional | 30 dias em rotação | sobrescrever automaticamente |

Não se aplica retenção automática a um dado envolvido em incidente, contestação, obrigação legal ou solicitação em atendimento. A exceção deve possuir responsável, motivo, escopo e data de revisão.

## 6. Direitos e procedimentos

### Estudante

O estudante deve conseguir:

- saber quais categorias de dados o ClassNotlibro guarda;
- consultar o próprio caderno;
- exportar o conteúdo quando o recurso for implantado;
- apagar o caderno de uma atividade;
- solicitar correção de identificação compartilhada pelo Moodle, observadas as limitações do sistema de origem;
- receber explicação clara de que tempo ativo é estimativa e não prova de leitura.

### Docente

O docente pode consultar indicadores da própria turma quando a finalidade estiver informada. Não pode ler comentários, textos de post-its ou desenhos privados por meio do relatório.

### Proprietário e administração

O proprietário do ClassClavis administra identidades, licenças e auditoria. Esse papel não concede acesso automático ao conteúdo privado do ClassNotlibro. Operações de exportação ou exclusão em lote devem exigir confirmação, cópia anterior quando cabível e registro de auditoria sem conteúdo privado.

## 7. Exclusão

1. revogar sessões e concessões antes de remover dados operacionais;
2. identificar exatamente instituição, turma, atividade, usuário e período envolvidos;
3. oferecer exportação quando a política aprovada assim exigir;
4. produzir uma cópia de segurança temporária antes de exclusão em lote;
5. executar a exclusão com consulta parametrizada e escopo limitado;
6. conferir contagens antes e depois;
7. registrar quem autorizou, quando ocorreu, qual escopo foi removido e quando o backup expirará;
8. nunca registrar no evento de auditoria o texto privado excluído.

O botão atual de limpeza do ClassNotlibro remove o estado do estudante na atividade autenticada. A exclusão administrativa por turma ou período ainda não está implementada e não deve ser improvisada diretamente no banco.

## 8. Cópia de segurança e recuperação

### Proposta para homologação

- backup diário dos bancos com dados mutáveis;
- retenção rotativa de 30 dias;
- criptografia em trânsito e em repouso pelo provedor;
- armazenamento fora de repositórios Git e sem links públicos;
- acesso limitado ao responsável técnico designado;
- teste de restauração trimestral em ambiente isolado;
- objetivo de perda máxima de dados de 24 horas (`RPO`);
- objetivo de restauração em até dois dias úteis (`RTO`).

Antes de migração de banco, exclusão em lote ou mudança de esquema, deve ser produzida uma cópia identificada por data, versão e ambiente. A cópia temporária deve receber data de expiração e ser eliminada após validação.

### Restauração

1. registrar o incidente ou motivo da restauração;
2. escolher uma cópia anterior conhecida e verificar sua integridade;
3. restaurar primeiro em ambiente isolado;
4. validar esquema, contagens, autorização e isolamento entre usuários;
5. aprovar a volta ao ambiente de homologação;
6. registrar resultado, perda estimada e medidas corretivas;
7. eliminar cópias temporárias criadas durante o procedimento.

## 9. Incidentes

Em suspeita de acesso indevido, perda, alteração ou exposição:

1. preservar evidências técnicas sem ampliar a exposição;
2. revogar chaves, sessões e concessões afetadas;
3. delimitar dados, titulares, período e sistemas envolvidos;
4. registrar decisões e medidas de contenção;
5. avaliar, com o responsável institucional, a necessidade de comunicação aos titulares e à ANPD;
6. corrigir a causa e testar a recuperação;
7. revisar esta política e os controles técnicos.

O canal e os responsáveis institucionais para incidentes ainda precisam ser definidos antes da produção. A ANPD mantém orientações para [comunicação de incidente de segurança](https://www.gov.br/anpd/pt-br/canais_atendimento/agente-de-tratamento/comunicado-de-incidente-de-seguranca-cis).

## 10. Responsabilidades ainda não definidas

Antes da produção, é necessário registrar:

- controlador e operadores em cada serviço;
- encarregado ou canal institucional de atendimento;
- base legal por finalidade;
- prazo institucional para registros acadêmicos e evidências avaliativas;
- procedimento de atendimento aos titulares;
- responsável por backup, restauração, renovação de serviços e resposta a incidentes;
- fornecedores, localização do tratamento e condições contratuais;
- aprovação para uso de nome, e-mail e indicadores em relatórios docentes.

## 11. Plano de implementação

### Etapa 1 — sem exclusão automática

- aprovar ou ajustar os prazos desta minuta;
- publicar aviso de privacidade simples para a homologação;
- incluir exportação do caderno pelo estudante;
- documentar fornecedores e responsáveis;
- criar inventário de backups existentes e eliminar cópias sem prazo.

### Etapa 2 — controles técnicos

- implementar expurgo de desafios e sessões no ClassClavis;
- separar eventos analíticos do conteúdo privado no ClassNotlibro;
- criar exportação e exclusão por titular, atividade, turma e período;
- implementar compactação segura das operações sincronizadas;
- registrar execução e falhas sem registrar conteúdo privado.

### Etapa 3 — validação

- testar exportação, expurgo e restauração somente com dados sintéticos;
- comprovar isolamento entre estudantes e turmas;
- simular perda e restauração;
- revisar acessibilidade e clareza dos avisos;
- obter aprovação institucional antes de ampliar o piloto.

## 12. Decisões necessárias

Esta minuta propõe, mas não aprova:

1. retenção do caderno por 180 dias após o período letivo;
2. retenção de eventos detalhados pelo mesmo período;
3. auditoria do ClassClavis por 12 meses;
4. backups diários por 30 dias;
5. `RPO` de 24 horas e `RTO` de dois dias úteis;
6. uso de agregados anonimizados após o expurgo do detalhe;
7. separação futura entre conteúdo privado, indicadores do ClassSaga e evidências do ClassGradus.

Até aprovação, continuam válidas as regras atuais de homologação: dados controlados, nenhuma ampliação para produção, nenhuma exclusão em lote e nenhuma nova coleta pelo ClassSaga ou ClassGradus.
