# Política de privacidade, retenção e recuperação do Ecossistema Class

> Os prazos de retenção abaixo não são prazos de login. Códigos, concessões e sessões técnicas estão explicados separadamente em [Prazos, validades e janelas de segurança](https://github.com/rgbittencourt/classclavis/blob/main/docs/PRAZOS-E-VALIDADES.md).

**Versão da minuta:** 0.5
**Data:** 5 de dezembro de 2026
**Responsável pela proposta:** Prof. Rogério Bittencourt · INOVALAB — IFSC  
**Situação:** parâmetros centrais e prazos técnicos do relatório aprovados para homologação; exclusão automática não ativada; depende de nova aprovação antes do uso em produção

## 1. Finalidade

Esta minuta organiza quais dados o Ecossistema Class trata, por que são necessários, quem pode acessá-los, por quanto tempo devem permanecer disponíveis e como devem ser excluídos ou recuperados.

Os prazos desta política não limitam o acesso do proprietário. A credencial pessoal, a sessão administrativa, a sessão do ClassAtrium e as sessões próprias das ferramentas protegidas são permanentes exclusivamente para o proprietário. Os intervalos de 5 e 10 minutos usados na navegação são janelas técnicas para transportar e validar autorizações; não são retenção de dados nem duração da licença. Para as demais pessoas, continuam valendo a data da licença e os prazos de sessão definidos pelo ClassClavis.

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

**Contrato ClassSaga aprovado para homologação:** a versão `0.8.1` limita o contrato a indicadores explicitamente permitidos, descarta campos desconhecidos, texto destacado e URLs completas, rejeita e-mail como identidade pseudônima e reserva tentativas, evidências e notas ao futuro contrato do ClassGradus. O ClassSaga é exclusivamente docente: estudantes não recebem acesso direto. Agregados permanentes exigem dez estudantes; recortes internos exigem cinco e não podem permitir dedução por diferença. A implementação não cria rota de ingestão nem armazenamento: `collectionEnabled` permanece `false`. Coleta real, armazenamento real e exclusão real dependem de autorizações posteriores.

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

## 5. Prazos para a homologação

Todos os parâmetros desta tabela foram aprovados pelo responsável em 3 de dezembro de 2026 para a homologação. Todos devem ser revistos antes da produção.

| Dado | Prazo | Destino ao final | Situação |
|---|---:|---|---|
| desafio de login do proprietário | 30 dias após uso, substituição ou vencimento | excluir registro técnico; manter somente evento mínimo de auditoria | aprovado para homologação |
| sessão administrativa encerrada ou vencida | 90 dias | excluir hash e registro de sessão | aprovado para homologação |
| convite encerrado e autorização pessoal vencida ou revogada | 180 dias | excluir segredo e dados de entrega; preservar decisão mínima na auditoria | aprovado para homologação |
| autorização de atividade vencida ou revogada | 180 dias | excluir a concessão persistente; preservar decisão mínima na auditoria | aprovado para homologação |
| identificador da mensagem enviada pelo provedor | 180 dias | excluir quando não houver investigação aberta | aprovado para homologação |
| licenças, direitos e vínculos revogados | 180 dias após a revogação | excluir ou anonimizar registros não obrigatórios; preservar decisão mínima na auditoria | aprovado para homologação |
| auditoria do ClassClavis | 18 meses | excluir ou agregar eventos sem identificação, salvo investigação ou obrigação aprovada | aprovado para homologação |
| caderno privado do estudante | período letivo ativo mais 365 dias | excluir estado remoto e operações relacionadas; não oferecer exportação discente | aprovado para homologação |
| eventos detalhados do ClassNotlibro | período letivo ativo mais 365 dias | excluir detalhe; conservar somente agregado efetivamente anonimizado se houver finalidade aprovada | aprovado para homologação |
| cópia local do navegador | período letivo mais 365 dias, com exclusão antecipada pelo estudante | limpar chaves locais e operações pendentes; dispositivo institucional deve limpar na troca de usuário | aprovado para homologação |
| marcações de exclusão e versões antigas de sincronização | 90 dias após a última sincronização confirmada | compactar definitivamente | aprovado para homologação |
| backup operacional | 90 dias em rotação | sobrescrever automaticamente | aprovado para homologação |

Não se aplica retenção automática a um dado envolvido em incidente, contestação, obrigação legal ou solicitação em atendimento. A exceção deve possuir responsável, motivo, escopo e data de revisão.

## 6. Entendendo os parâmetros aprovados

Esta seção explica em linguagem simples o que foi decidido para a homologação. Os parâmetros não são todos a mesma coisa: **retenção** define por quanto tempo um dado permanece; **backup** define por quanto tempo uma cópia de segurança é guardada; **RPO** indica quanto dado recente pode ser perdido; **RTO** indica em quanto tempo se pretende restabelecer o serviço.

### 6.1. Cadernos: período letivo mais 365 dias

**O que é:** o caderno reúne destaques, comentários, post-its e desenhos particulares que o estudante produziu sobre uma aula.

**Para que serve o prazo:** permite que o estudante retome o material depois do encerramento da disciplina e consulte suas anotações no período seguinte antes da exclusão.

**Valor aprovado:** o caderno permanece durante todo o período letivo e por mais **365 dias** depois de seu encerramento.

**Quando começa a contar:** a contagem começa na data oficial de encerramento do período letivo ou da oferta da turma, não na data do último acesso do estudante.

**Exemplo:** se o período letivo terminar em 20 de dezembro de 2026, o prazo adicional termina em 20 de dezembro de 2027. Depois disso, o estado remoto do caderno e suas operações relacionadas poderão ser excluídos, salvo exceção formalmente registrada.

**O que já foi implementado:** a atividade recebe `period_end`, o painel mostra a data-limite calculada, o estudante pode excluir antecipadamente somente o próprio caderno da atividade autenticada desde a versão `0.8.0` e recebe aviso prévio de vencimento desde a versão `0.9.0`. A exportação JSON existente em versões anteriores foi removida na versão `0.12.2`.

**Parâmetros do aviso:** o primeiro alerta começa quando faltam **90 dias** para a data-limite. Nos **últimos 30 dias**, a mensagem recebe destaque de urgência. O relatório autenticado calcula os dias restantes no servidor. A interface não oferece exportação ao estudante.

**O que esses parâmetros não fazem:** 90 e 30 dias não são novos prazos de retenção. Eles apenas controlam quando a comunicação aparece. O prazo do caderno continua sendo período letivo mais 365 dias. O aviso não apaga, não agenda exclusão e não envia conteúdo privado para terceiros.

**Como funciona a exclusão individual:** exige a frase literal `EXCLUIR MEU CADERNO`; apaga conteúdo, eventos pessoais e cópia local somente no escopo plataforma + usuário + curso + atividade da sessão LTI atual; não abre consulta ou exclusão de cadernos de terceiros; e preserva por 18 meses apenas um comprovante mínimo com data, versão e totais, sem texto privado, post-it, desenho ou token. As rotas antigas sem confirmação retornam erro e não excluem dados.

**Validação realizada:** em 3 de dezembro de 2026, a exclusão foi executada na atividade oculta `144412` do curso-laboratório. A interface confirmou o sucesso, os três contadores ficaram em zero e permaneceram zerados depois de recarregar a atividade. O curso de produção não foi acessado.

**O que ainda precisa ser implementado:** exclusão administrativa segura por turma ou período. O aviso prévio e a exclusão individual pelo titular já estão implementados; a exclusão automática continua desativada.

**Simulação administrativa disponível:** no ClassNotlibro `0.10.0`, o docente autenticado pode consultar uma simulação limitada à atividade LTI atual. O servidor usa a data `period_end` da própria atividade, calcula o prazo de período letivo mais 365 dias e devolve somente totais agregados. A resposta contém `mode: dry-run`, `deletesPerformed: 0` e `realDeletionAvailable: false`.

**Por que o escopo inicial é a atividade:** cada atividade pode ter sua própria data oficial de encerramento. Aplicar uma única data presumida a toda a turma poderia classificar cadernos incorretamente. A ampliação para turma ou período dependerá de um cadastro confiável de datas por atividade.

**Proteções da simulação:** acesso exclusivo do docente da turma; escopo fixo na atividade autenticada; comprovantes antigos de exclusão fora da contagem operacional; nenhuma identificação de estudante; nenhum texto, post-it ou desenho; e ausência completa de rota administrativa destrutiva.

**Cadastro confiável de datas:** desde o ClassNotlibro `0.11.0`, o `period_end` válido recebido dentro do lançamento LTI assinado é persistido em registro técnico separado, usando um usuário interno reservado que não representa pessoa. A simulação consulta esse cadastro. Não existe edição manual; data inválida rejeita o lançamento e atividade sem data não recebe registro.

**Dados do cadastro:** curso, recurso LTI, identificador Class opcional, fim do período, data-limite, origem `signed_lti_custom_parameter` e data de registro. O cadastro não guarda identidade de estudante, conteúdo do caderno ou eventos pessoais e não entra nos relatórios pedagógicos.

**Validação realizada:** a atividade oculta `144412`, no curso-laboratório `2695`, registrou o recurso `447`, o identificador `classnotlibro:1296e8dc-e2c2-4b06-86b8-68e4c7736980`, fim do período em `20/12/2026` e data-limite em `20/12/2027`, com origem mostrada como **LTI assinado**.

**Simulação consolidada do curso:** desde o ClassNotlibro `0.12.1`, o docente autenticado pode consultar todas as atividades encontradas na própria turma. A consulta mostra somente identificadores de atividade, situação do prazo e totais agregados. O curso vem da sessão LTI e não pode ser trocado por parâmetro livre. Nomes, identificadores de estudantes e conteúdo privado não fazem parte da resposta.

**Validação consolidada:** no curso-laboratório foram encontradas oito atividades, sete sem data oficial e uma dentro do prazo até `20/12/2027`. Nenhuma atividade ou caderno estava elegível, nenhuma remoção ocorreu e o registro técnico do cadastro de datas foi explicitamente retirado da contagem pedagógica.

**Migração controlada de legado:** a Extensão ClassPuente `0.6.2` permite acrescentar `period_end` no formulário de uma atividade antiga, inclusive quando a autorização já existe. A data é validada, parâmetros anteriores são preservados e o Moodle não salva sem confirmação explícita do professor. Na validação da atividade oculta `141901`, o recurso `430` passou a ter data assinada e prazo até `20/12/2027`; as pendências sem data caíram de sete para seis, sem exclusão de dados.

**Migração concluída no laboratório:** após autorização explícita, as outras seis atividades do curso-laboratório receberam a mesma data oficial. Os oito recursos `430`–`435`, `446` e `447` passaram a constar no cadastro assinado, todos dentro do prazo até `20/12/2027`. A simulação final confirmou zero pendências de data, zero dados elegíveis e zero remoções. O curso de produção não foi acessado.

### 6.2. Eventos detalhados: período letivo mais 365 dias

**O que são:** registros de interação, como início de sessão, tempo ativo estimado, criação ou exclusão de um destaque, reprodução de vídeo e abertura de recurso. Eles não devem conter o texto privado das anotações ou dos post-its.

**Para que servem:** permitem formar relatórios pedagógicos, conferir o funcionamento do piloto e compreender como os recursos foram utilizados.

**Valor aprovado:** permanecem durante o período letivo e por mais **365 dias**.

**Quando começa a contar:** utiliza a mesma data oficial de encerramento aplicada ao caderno.

**Ao final:** o detalhe identificável deve ser excluído. Somente um agregado efetivamente anonimizado poderá permanecer quando houver finalidade aprovada.

**Atenção:** tempo ativo é uma estimativa baseada em página visível e interação recente. Não comprova leitura, aprendizagem ou presença contínua.

### 6.3. Auditoria do ClassClavis: 18 meses

**O que é:** histórico de decisões de segurança, como autorização permitida ou recusada, emissão e revogação de licença, uso de código e alteração administrativa.

**Para que serve:** investigar incidentes, explicar por que um acesso foi concedido ou negado e demonstrar que ações administrativas foram registradas.

**Valor aprovado:** **18 meses** a partir da data de cada evento.

**Ao final:** o evento deve ser excluído ou transformado em informação sem identificação quando isso ainda tiver finalidade legítima. Eventos ligados a incidente ou obrigação formal podem permanecer durante a exceção documentada.

**O que a auditoria não deve guardar:** senha, código de uso único em texto aberto, token, chave secreta, comentário, post-it, desenho ou conteúdo pedagógico privado.

### 6.4. Backups: 90 dias

**O que são:** cópias de segurança usadas para recuperar o sistema depois de falha, corrupção de banco, erro operacional ou incidente.

**Para que servem:** permitem voltar a um estado anterior conhecido quando a base principal não puder ser utilizada com segurança.

**Valor aprovado:** backups diários em rotação por **90 dias**. A cópia mais antiga deve expirar automaticamente quando completar esse prazo.

**Consequência importante:** um dado excluído da base ativa pode continuar dentro de uma cópia de segurança até que ela complete 90 dias. O backup não deve ser consultado como banco comum nem usado para reintroduzir deliberadamente um dado já excluído. Se uma restauração legítima recuperar dados que deveriam estar apagados, a rotina de exclusão deve ser reaplicada.

**Proteções necessárias:** criptografia, acesso restrito, inventário das cópias, data de expiração e teste periódico de restauração. Backups nunca devem ir para Git ou para links públicos.

### 6.5. RPO: perda máxima de 24 horas

**O que significa:** `RPO` é a sigla de *Recovery Point Objective*, ou objetivo de ponto de recuperação. Ele responde: **até quanto trabalho recente pode ser perdido se for necessário restaurar uma cópia?**

**Valor aprovado:** no máximo **24 horas** de alterações.

**Exemplo:** se ocorrer uma falha na terça-feira às 15h, a recuperação deve utilizar uma cópia que, em condições normais, não seja anterior a segunda-feira às 15h.

**Como atender:** realizar backup pelo menos uma vez ao dia e monitorar se a cópia terminou corretamente. Fazer backup diário sem verificar falhas não garante o RPO.

### 6.6. RTO: restauração em até dois dias úteis

**O que significa:** `RTO` é a sigla de *Recovery Time Objective*, ou objetivo de tempo de recuperação. Ele responde: **quanto tempo o serviço pode levar para voltar depois que a recuperação for formalmente iniciada?**

**Valor aprovado:** até **dois dias úteis**.

**Exemplo:** se uma restauração for iniciada na segunda-feira útil, o objetivo é concluir a recuperação e a validação até quarta-feira. Feriados e fins de semana não entram na contagem.

**O que significa “voltar”:** não basta o servidor responder. É necessário conferir banco, esquema, autenticação, autorizações e isolamento dos dados antes de liberar novamente o serviço.

**Limite:** trata-se de um objetivo operacional para homologação, não de promessa absoluta. Dependências externas e incidentes graves devem ser registradas quando impedirem o cumprimento.

### 6.7. Agregados anonimizados após o expurgo

**O que são:** totais ou estatísticas que não permitem identificar uma pessoa, como quantidade geral de sessões por período ou uso total de uma ferramenta.

**Decisão aprovada:** agregados podem permanecer depois da exclusão do detalhe somente quando forem **efetivamente anonimizados** e existir finalidade aprovada.

**O que não basta:** retirar nome e e-mail não torna automaticamente um dado anônimo. Um registro com turma, horário, atividade rara e apenas um estudante ainda pode permitir reidentificação.

**Proteções necessárias:** remover identificadores, reduzir precisão de datas, evitar combinações raras, impedir filtros que isolem uma pessoa e adotar um limite mínimo de participantes antes de exibir resultados. O limite numérico mínimo ainda deverá ser definido antes da implementação.

**Regra de segurança:** se houver dúvida razoável sobre a possibilidade de reconhecer alguém, o dado deve continuar sendo tratado como pessoal e seguir o prazo dos eventos detalhados.

### 6.8. Desafios de login: 30 dias

**O que são:** registros temporários criados quando o proprietário pede um código por e-mail. O código aberto não é guardado; permanece apenas seu hash, a validade, as tentativas e a situação do envio.

**Valor aprovado:** **30 dias** depois do uso, substituição ou vencimento. Esse tempo permite diagnosticar falhas recentes e tentativas abusivas sem conservar indefinidamente um registro que já não pode autenticar ninguém.

**Ao final:** excluir o desafio técnico. O evento mínimo de auditoria segue seu próprio prazo de 18 meses e nunca deve conter o código.

### 6.9. Sessões administrativas: 90 dias

**O que são:** registros que representam uma entrada autenticada no painel do proprietário. O banco guarda somente o hash do segredo, além de criação, validade, último uso e revogação.

**Valor aprovado:** **90 dias** depois do encerramento ou vencimento. O prazo ajuda a investigar acessos administrativos recentes e, ao mesmo tempo, limita a permanência de hashes que já não possuem utilidade operacional.

**Ao final:** excluir o registro da sessão e seu hash. A decisão de emissão ou revogação permanece apenas na auditoria pelo prazo próprio.

#### 6.9.1. Como funciona o primeiro expurgo real

O ClassClavis `0.30.0` implementa somente as duas categorias anteriores. O expurgo não roda sozinho em horário programado. O proprietário precisa estar autenticado, consultar os totais elegíveis, possuir uma cópia de segurança recente e confirmar expressamente a operação.

Quando executado, o sistema:

1. calcula a data de corte de 30 dias para desafios e de 90 dias para sessões;
2. exclui apenas registros encerrados antes dessas datas;
3. não exclui sessões ainda válidas, auditoria, pessoas, licenças, autorizações ou conteúdo pedagógico;
4. registra na auditoria quantos desafios e quantas sessões foram removidos;
5. não tenta automaticamente nenhuma outra categoria.

Em 3 de dezembro de 2026, a primeira execução em homologação foi precedida por exportação do banco. Havia zero desafios e zero sessões elegíveis, de modo que nenhum registro foi apagado. A confirmação do painel e uma verificação operacional quase simultânea geraram dois eventos de auditoria, ambos com zero exclusões. Os dois foram preservados porque representam fielmente o que ocorreu e não expõem conteúdo privado.

Se uma execução for repetida sem existirem novos registros elegíveis, ela remove zero registros e cria apenas uma nova evidência de auditoria. Isso torna a rotina segura para verificação, mas não dispensa conferir os totais nem fazer o backup antes de uma execução futura que possa realmente apagar dados.

### 6.10. Convites e autorizações de acesso: 180 dias

**O que são:** convites de ingresso e códigos pessoais usados para identificar alguém no ClassAtrium. Eles podem possuir e-mail de entrega, validade, situação e segredo armazenado somente como hash.

**Valor aprovado:** **180 dias** depois do aceite, revogação ou vencimento. O período permite resolver dúvidas de acesso e entrega durante a homologação sem conservar indefinidamente códigos inutilizados.

**Ao final:** excluir o segredo e os dados operacionais que deixaram de ser necessários. A identidade da pessoa, uma licença ainda válida e a auditoria não devem ser apagadas apenas porque um código antigo expirou.

### 6.11. Autorizações de atividade: 180 dias

**O que são:** concessões persistentes criadas pelo ClassPuente para permitir que uma atividade específica ofereça o ClassNotlibro. Elas relacionam pessoa, aplicação, atividade, capacidade, validade e revogação.

**Valor aprovado:** **180 dias** depois do vencimento ou da revogação.

**Ao final:** excluir a concessão persistente encerrada, preservando somente o evento mínimo de auditoria. Uma atividade ainda autorizada não entra no expurgo, mesmo que tenha sido criada há mais tempo.

### 6.12. Licenças revogadas: 180 dias

**O que são:** licenças e direitos que deixaram de conceder ferramentas porque foram revogados. Mantê-los temporariamente ajuda a explicar decisões recentes de acesso e a conferir a revogação.

**Valor aprovado:** **180 dias** contados da revogação.

**Ao final:** excluir ou anonimizar o que não for necessário, preservando na auditoria a decisão mínima pelo prazo de 18 meses. A licença global protegida do proprietário não faz parte desse expurgo.

### 6.13. Identificadores de entrega de e-mail: 180 dias

**O que são:** códigos técnicos devolvidos pelo provedor de e-mail para localizar uma mensagem enviada. Eles não são o código de acesso recebido pela pessoa.

**Valor aprovado:** **180 dias** depois do envio. O prazo permite investigar falhas, rejeições e dúvidas de entrega recentes.

**Ao final:** remover o identificador, salvo investigação formal ainda aberta. A auditoria mínima do envio segue seu prazo próprio e não deve conter o conteúdo da mensagem nem o código de acesso.

### 6.14. Cópia local do navegador: período letivo mais 365 dias

**O que é:** cópia usada para manter o caderno disponível e preservar alterações ainda não sincronizadas naquele navegador.

**Valor aprovado:** o mesmo prazo do caderno remoto: período letivo mais **365 dias**. O estudante pode apagar antes. Em dispositivo institucional compartilhado, a cópia deve ser limpa quando houver troca de usuário ou redefinição do equipamento.

**Limite técnico:** para calcular a data automaticamente, a atividade precisa receber uma data confiável de encerramento do período. Enquanto ela não estiver configurada, o relatório deve informar `period_end_required` e não presumir uma data.

### 6.15. Marcações e versões de sincronização: 90 dias

**O que são:** registros técnicos usados para informar que um item foi excluído e evitar que uma cópia antiga em outro dispositivo o faça reaparecer. Versões anteriores, quando existirem, servem para resolver conflitos de sincronização.

**Valor aprovado:** **90 dias** depois da última sincronização confirmada.

**Ao final:** compactar definitivamente a marcação ou versão antiga. O estado atual do caderno não deve ser removido por essa compactação.

### 6.16. Resumo dos valores

| Parâmetro | Valor aprovado | Em linguagem simples |
|---|---:|---|
| Cadernos | período letivo + 365 dias | guardar por um ano depois do fim da turma |
| Eventos detalhados | período letivo + 365 dias | guardar o histórico detalhado pelo mesmo período |
| Auditoria | 18 meses por evento | manter o histórico de segurança por um ano e meio |
| Desafios de login | 30 dias após encerramento | guardar temporariamente o diagnóstico de códigos já inutilizados |
| Sessões administrativas | 90 dias após encerramento | manter por três meses o histórico técnico da sessão encerrada |
| Convites e autorizações de acesso | 180 dias após encerramento | manter por seis meses para esclarecer problemas recentes de acesso |
| Autorizações de atividade | 180 dias após encerramento | manter por seis meses a concessão encerrada de uma atividade |
| Licenças revogadas | 180 dias após revogação | manter por seis meses para explicar a decisão recente |
| Identificadores de entrega | 180 dias após envio | guardar temporariamente a referência técnica do provedor |
| Cópia local | período letivo + 365 dias | acompanhar o prazo do caderno, permitindo exclusão antecipada |
| Marcações e versões de sincronização | 90 dias após sincronização confirmada | evitar reaparecimento de dados antes da compactação |
| Backups | 90 dias | manter cópias diárias em rotação por três meses |
| RPO | 24 horas | em uma recuperação, perder no máximo um dia de alterações |
| RTO | até 2 dias úteis | recuperar e validar o serviço em até dois dias úteis |
| Agregados | sem prazo fixado, quando efetivamente anônimos | conservar apenas estatísticas que não identifiquem pessoas |

## 7. Direitos e procedimentos

### Estudante

O estudante deve conseguir:

- saber quais categorias de dados o ClassNotlibro guarda;
- consultar o próprio caderno;
- exportar o próprio conteúdo diretamente na aula autenticada;
- apagar o caderno de uma atividade;
- solicitar correção de identificação compartilhada pelo Moodle, observadas as limitações do sistema de origem;
- receber explicação clara de que tempo ativo é estimativa e não prova de leitura.

### Docente

O docente pode consultar indicadores da própria turma quando a finalidade estiver informada. Não pode ler comentários, textos de post-its ou desenhos privados por meio do relatório.

### Proprietário e administração

O proprietário do ClassClavis administra identidades, licenças e auditoria. Esse papel não concede acesso automático ao conteúdo privado do ClassNotlibro. Operações de exportação ou exclusão em lote devem exigir confirmação, cópia anterior quando cabível e registro de auditoria sem conteúdo privado.

## 8. Exclusão

1. revogar sessões e concessões antes de remover dados operacionais;
2. identificar exatamente instituição, turma, atividade, usuário e período envolvidos;
3. oferecer exportação quando a política aprovada assim exigir;
4. produzir uma cópia de segurança temporária antes de exclusão em lote;
5. executar a exclusão com consulta parametrizada e escopo limitado;
6. conferir contagens antes e depois;
7. registrar quem autorizou, quando ocorreu, qual escopo foi removido e quando o backup expirará;
8. nunca registrar no evento de auditoria o texto privado excluído.

O botão `Excluir meu caderno` do ClassNotlibro `0.8.0` remove o conteúdo e os eventos pessoais do estudante somente na atividade autenticada, após confirmação literal, e preserva o comprovante mínimo por 18 meses. O ClassNotlibro `0.10.0` acrescenta apenas a simulação administrativa por atividade, sem exclusão. A exclusão administrativa real por turma ou período ainda não está implementada e não deve ser improvisada diretamente no banco.

## 9. Cópia de segurança e recuperação

### Proposta para homologação

- backup diário dos bancos com dados mutáveis;
- retenção rotativa de 90 dias;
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

## 10. Incidentes

Em suspeita de acesso indevido, perda, alteração ou exposição:

1. preservar evidências técnicas sem ampliar a exposição;
2. revogar chaves, sessões e concessões afetadas;
3. delimitar dados, titulares, período e sistemas envolvidos;
4. registrar decisões e medidas de contenção;
5. avaliar, com o responsável institucional, a necessidade de comunicação aos titulares e à ANPD;
6. corrigir a causa e testar a recuperação;
7. revisar esta política e os controles técnicos.

O canal e os responsáveis institucionais para incidentes ainda precisam ser definidos antes da produção. A ANPD mantém orientações para [comunicação de incidente de segurança](https://www.gov.br/anpd/pt-br/canais_atendimento/agente-de-tratamento/comunicado-de-incidente-de-seguranca-cis).

## 11. Responsabilidades ainda não definidas

Antes da produção, é necessário registrar:

- controlador e operadores em cada serviço;
- encarregado ou canal institucional de atendimento;
- base legal por finalidade;
- prazo institucional para registros acadêmicos e evidências avaliativas;
- procedimento de atendimento aos titulares;
- responsável por backup, restauração, renovação de serviços e resposta a incidentes;
- fornecedores, localização do tratamento e condições contratuais;
- aprovação para uso de nome, e-mail e indicadores em relatórios docentes.

## 12. Plano de implementação

### Etapa 1 — governança e transparência

- revisar antes da produção os prazos aprovados para homologação;
- publicar aviso de privacidade simples para a homologação;
- manter e testar a exportação do caderno já disponível ao estudante;
- documentar fornecedores e responsáveis;
- criar inventário de backups existentes e eliminar cópias sem prazo.

### Etapa 2 — controles técnicos

- manter operacional o expurgo manual de desafios e sessões no ClassClavis, já implantado e validado em homologação;
- separar eventos analíticos do conteúdo privado no ClassNotlibro;
- manter o aviso prévio, a exportação e a exclusão já implementada por titular e atividade e implementar, separadamente, a exclusão administrativa por turma e período;
- implementar compactação segura das operações sincronizadas;
- registrar execução e falhas sem registrar conteúdo privado.

### Etapa 3 — validação

- testar exportação, expurgo e restauração somente com dados sintéticos;
- comprovar isolamento entre estudantes e turmas;
- simular perda e restauração;
- revisar acessibilidade e clareza dos avisos;
- obter aprovação institucional antes de ampliar o piloto.

## 13. Decisões registradas

Foram aprovados para homologação em 3 de dezembro de 2026:

1. retenção do caderno por 365 dias após o período letivo;
2. retenção de eventos detalhados pelo mesmo período;
3. auditoria do ClassClavis por 18 meses;
4. backups diários em rotação por 90 dias;
5. `RPO` de 24 horas e `RTO` de dois dias úteis;
6. permanência de agregados somente quando efetivamente anonimizados e protegidos contra reidentificação, inclusive em turmas pequenas;
7. separação futura entre conteúdo privado, indicadores do ClassSaga e evidências do ClassGradus.

Todos os prazos desta minuta foram aprovados para homologação. Em 3 de dezembro de 2026, foi autorizada e implantada somente a primeira etapa do expurgo real no ClassClavis `0.30.0`: desafios de login encerrados há mais de 30 dias e sessões administrativas encerradas há mais de 90 dias. A operação é manual, exige sessão do proprietário, confirmação literal e backup anterior, e registra sua execução na auditoria. A primeira execução encontrou zero registros elegíveis e não apagou dados. Convites, autorizações, licenças revogadas, identificadores de entrega de e-mail e eventos de auditoria continuam apenas em `dry-run`; sua ativação depende de nova autorização explícita. Permanecem vedadas a ampliação para produção, a exclusão automática agendada e qualquer nova coleta pelo ClassSaga ou ClassGradus.
