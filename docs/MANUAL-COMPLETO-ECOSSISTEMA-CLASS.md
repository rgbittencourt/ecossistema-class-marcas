# Manual Completo do Ecossistema Class

**Versão do manual:** 1.32.0
**Atualização:** 6 de dezembro de 2026
**Responsável:** Prof. Rogério Bittencourt · INOVALAB — IFSC

Este é o ponto central de orientação do Ecossistema Digital de Aprendizagem Class. Ele organiza o percurso completo e encaminha aos manuais específicos, que permanecem próximos ao código de cada aplicação para evoluírem junto com ela.

## 1. Visão geral

O ecossistema transforma uma intenção pedagógica em aulas publicadas, integradas ao Moodle, anotáveis, avaliáveis e acompanhadas por relatórios:

`ClassAuthor → ClassAtelier → ClassAcervo → ClassPuente → Moodle`

Camadas complementares:

- **ClassNotlibro:** leitura ativa e anotações privadas;
- **ClassElenchos:** criação de exercícios, quizzes e experiências interativas;
- **ClassGradus:** atividades avaliativas, notas e integração acadêmica;
- **ClassSaga:** relatórios e trajetórias de aprendizagem;
- **ClassClavis:** identidade, licenças, concessões e auditoria;
- **ClassAtrium:** porta de entrada para as ferramentas autorizadas.

## 2. Ferramentas, versões e manuais

| Ferramenta | Versão | Situação | Finalidade | Manual |
|---|---:|---|---|---|
| ClassAuthor | `2.0.0` | Em produção, com acesso protegido e design principal consolidado | Planejar e gerar aulas | [Abrir](https://classauthor.vercel.app/manual/index.html#author) |
| ClassAtelier | `1.40.2` | Em produção, com acesso protegido | Editar, compor e finalizar aulas | [Abrir](https://rgbittencourt.github.io/classatelier/manual/) |
| ClassAcervo | `1.9.1` | Em produção, com área de gestão protegida | Organizar e publicar materiais | [Abrir](https://rgbittencourt.github.io/classacervo/manual/) |
| ClassPuente | `0.12.1` | Em produção, com acesso protegido | Integrar publicações ao Moodle e LTI | [Abrir](https://rgbittencourt.github.io/classpuente/public/) |
| ClassNotlibro | `0.12.2` | Em produção | Caderno privado incorporado à aula e retenção por atividade validada pelo LTI | [Abrir](https://github.com/rgbittencourt/classnotlibro#readme) |
| ClassSaga | demonstração `0.6.3`; contrato docente `0.8.1` | Início da implementação | Relatórios e trajetórias | [Abrir](https://github.com/rgbittencourt/classsaga/blob/main/docs/MANUAL-USO.md) |
| ClassClavis | `0.39.0` | Em produção na homologação | Autorizar quem pode usar cada ferramenta e até quando | [Abrir aplicação](https://classclavis-homologacao.rogerio-bittencourt-1a9.workers.dev/) · [Fluxo operacional](https://github.com/rgbittencourt/classclavis/blob/main/docs/FLUXO-OPERACIONAL.md) |
| ClassGradus | `0.1.0-alpha.1` | Início da implementação | Avaliações e notas | Em preparação |
| ClassElenchos | `0.1.0-alpha.1` | Em produção | Exercícios e quizzes | Em produção |
| ClassAtrium | `0.19.0` | Em produção | Portal do ecossistema e corredor de lançamento licenciado | [Abrir](https://rgbittencourt.github.io/classatrium/) |

## 3. Percurso de produção

1. No **ClassAuthor**, o professor planeja objetivos, percurso, fontes e estrutura da aula.
2. A aula segue para o **ClassAtelier**, onde recebe acabamento visual e pode ter o ClassNotlibro habilitado.
3. O **ClassAcervo** organiza o curso, publica os arquivos no GitHub e preserva os projetos editáveis.
4. O **ClassPuente** prepara a integração com a sala Moodle, inclusive LTI quando necessário.
5. O estudante acessa a aula. Se habilitado, o **ClassNotlibro** mantém suas anotações privadas.
6. Futuramente, indicadores pedagógicos autorizados poderão alimentar o **ClassSaga**, que ainda está no início da implementação.
7. O **ClassElenchos**, já em produção, cria exercícios e quizzes; a administração posterior pelo **ClassGradus** ainda está no início da implementação.
8. O **ClassClavis** controla quem pode acessar cada ferramenta; o **ClassAtrium** apresenta somente o que foi autorizado.

## 4. Versionamento

Todas as ferramentas usam Versionamento Semântico `MAJOR.MINOR.PATCH`. Pré-lançamentos usam sufixos como `-alpha.1` ou `-beta.1`. Cada publicação deve sincronizar código, rodapé, changelog e etiqueta Git.

### 4.1 Versões automáticas nos cards do ClassAtrium

Desde o ClassAtrium `0.19.0` e o ClassClavis `0.39.0`, não é mais necessário editar manualmente o card depois de publicar uma nova versão de uma ferramenta:

1. ao abrir o portal, o ClassAtrium solicita ao ClassClavis somente as ferramentas licenciadas;
2. o ClassClavis consulta, em paralelo, a página ou o endpoint oficial publicado por cada aplicação;
3. a versão encontrada é devolvida junto com o catálogo autorizado e aparece no card correspondente;
4. enquanto o portal permanecer aberto, o Atrium consulta novamente a cada **cinco minutos**;
5. o ClassClavis mantém cache pelo mesmo período, evitando consultas excessivas;
6. se uma aplicação ou o GitHub estiver temporariamente indisponível, o card conserva a última versão conhecida no catálogo, sem desaparecer e sem impedir o acesso;
7. ClassGradus e ClassElenchos já possuem fontes previstas e passarão a atualizar automaticamente quando suas publicações estiverem disponíveis.

O intervalo de cinco minutos é somente o prazo de atualização visual da versão. Ele não é validade de licença, credencial, concessão ou sessão e não altera nenhum dos prazos de segurança descritos neste manual. A versão automática também não concede acesso: o card continua aparecendo apenas quando o ClassClavis confirma que aquela ferramenta pertence à licença da pessoa.

## 5. Interface e identidade

O ClassAuthor é a referência integral de interface. Consulte o [Padrão de Interface](PADRAO-DE-INTERFACE.md) e o [Checklist de Conformidade](CHECKLIST-DE-CONFORMIDADE.md) antes de publicar qualquer alteração.

## 6. Privacidade e dados

- anotações textuais do estudante são privadas;
- relatórios podem indicar tipo, momento e localização da interação sem expor o texto privado;
- credenciais e tokens nunca devem aparecer em URLs públicas, repositórios ou relatórios;
- coleta de eventos deve ser mínima, explicável e vinculada a uma finalidade pedagógica;
- exclusão, retenção e manutenção devem ser documentadas por aplicação.

O inventário técnico, os prazos da homologação e os procedimentos de exclusão, backup, restauração e incidentes estão na [Política de privacidade, retenção e recuperação](POLITICA-DE-PRIVACIDADE-RETENCAO-E-RECUPERACAO.md). Todos os parâmetros da tabela foram aprovados para homologação. No ClassClavis, somente desafios de login encerrados há mais de 30 dias e sessões administrativas encerradas há mais de 90 dias podem ser expurgados, sempre por operação manual autenticada, confirmação explícita e backup anterior. As demais categorias permanecem em simulação. Não existe exclusão automática agendada. O documento não substitui aprovação institucional para produção e não autoriza coleta nova.

O estudante não acessa ferramentas do Ecossistema Class. Ele assiste à aula no Moodle e, quando o professor habilita o ClassNotlibro, usa somente o caderno incorporado. A exportação JSON existente em versões anteriores foi removida no ClassNotlibro `0.12.2`.

Desde o ClassNotlibro `0.8.0`, o estudante também pode excluir antecipadamente **somente o próprio caderno daquela atividade**. A operação exige a frase literal `EXCLUIR MEU CADERNO`, elimina o conteúdo e os eventos pessoais vinculados à sessão LTI autenticada e preserva por 18 meses apenas um comprovante mínimo com data, versão e totais apagados. Esse comprovante não contém texto de anotações, post-its, desenhos ou tokens. As rotas antigas sem confirmação foram bloqueadas. Em 3 de dezembro de 2026, o fluxo foi validado na atividade oculta `144412` do curso-laboratório: a mensagem de sucesso apareceu e os três contadores permaneceram em zero após recarregar a página.

Desde o ClassNotlibro `0.9.0`, o estudante recebe um aviso prévio nos **90 dias anteriores** à data-limite do caderno e uma mensagem reforçada nos **últimos 30 dias**. Esses números são janelas de comunicação: não alteram o prazo de retenção, não apagam o caderno e não ativam agendamento automático. O aviso não oferece exportação.

Desde o ClassNotlibro `0.10.0`, o docente autenticado da turma pode abrir **Simular expurgo** no painel de relatórios. A página usa somente a atividade LTI atual e sua data `period_end`, mostra totais agregados e informa se o prazo já terminou. Ela não mostra nomes, identificadores dos estudantes nem conteúdo privado. A simulação não possui botão de exclusão, sempre informa `deletesPerformed: 0` e não cria um endpoint administrativo destrutivo.

Em 3 de dezembro de 2026, a simulação foi validada na atividade oculta `144412` do curso-laboratório `2695`, cujo identificador LTI interno é `447`. A data-limite calculada foi `20/12/2027`; a atividade estava dentro do prazo, havia zero cadernos elegíveis e nenhuma remoção foi executada. O curso de produção não foi acessado.

Desde o ClassNotlibro `0.11.0`, cada lançamento LTI assinado que traz um `period_end` válido atualiza um cadastro técnico separado dos cadernos. O registro contém apenas curso, recurso LTI, identificador Class opcional, fim do período, data-limite, origem e data de atualização. Não contém estudante, anotação, post-it ou desenho. Datas inválidas bloqueiam o lançamento e datas ausentes não criam registro. Não existe formulário ou API para edição manual.

O docente encontra a consulta em **Datas de retenção**. Em 3 de dezembro de 2026, a atividade oculta `144412` registrou o recurso `447`, o identificador estável `classnotlibro:1296e8dc-e2c2-4b06-86b8-68e4c7736980`, fim do período `20/12/2026`, data-limite `20/12/2027` e origem **LTI assinado**. A simulação administrativa passou a consultar esse cadastro persistente.

Desde o ClassNotlibro `0.12.1`, o docente também pode abrir **Simular curso**. A página consolida todas as atividades encontradas na turma autenticada e separa as situações **Prazo vencido**, **Dentro do prazo** e **Sem data oficial**. Exibe apenas totais por atividade e do curso, não permite escolher outro curso por parâmetro e continua exclusivamente em `dry-run`, sem botão ou rota de exclusão.

Na validação real do curso-laboratório, foram encontradas oito atividades: sete legadas sem data oficial e o recurso `447` dentro do prazo até `20/12/2027`. Havia zero atividades e cadernos elegíveis, e foram executadas zero remoções. A correção `0.12.1` garante que o registro técnico usado para guardar a data não seja contado como uma atividade pedagógica.

## 7. Manutenção deste manual

O manual central registra o percurso e os endereços oficiais. Instruções operacionais detalhadas permanecem nos repositórios das ferramentas. Ao alterar versão, endereço ou função de uma aplicação, deve-se atualizar também esta tabela e o catálogo do ClassAtrium.

## 8. Acesso, links diretos e licenciamento

O ClassAtrium é o portal de entrada, mas não constitui sozinho uma barreira de segurança. Um endereço público pode ser salvo, compartilhado ou digitado diretamente. Por isso, a proteção definitiva deve existir também dentro de cada aplicação.

O fluxo pessoal de homologação adotado é:

1. o proprietário libera no **ClassClavis** uma pessoa, escolhe as ferramentas e define a validade;
2. o ClassClavis exibe uma única vez um código pessoal e armazena somente seu hash irreversível;
3. a pessoa informa o código na capa do **ClassAtrium**;
4. o ClassClavis valida situação e prazo e emite uma concessão assinada de curta duração;
5. o ClassAtrium apresenta somente as ferramentas autorizadas;
6. ao clicar em um card, o ClassAtrium solicita um novo lançamento ao ClassClavis;
7. o ClassClavis recalcula a licença, escolhe o endereço oficial no catálogo central e emite uma concessão de cinco minutos destinada somente àquela ferramenta;
8. decisões permitidas e negadas são registradas para auditoria, sem armazenar senhas, conteúdo pedagógico ou textos privados.

O navegador não escolhe o endereço final: ele recebe do ClassClavis a URL oficial depois da nova decisão. A concessão é levada no fragmento do endereço, parte que não é enviada ao servidor de hospedagem, e deve ser retirada imediatamente pela aplicação de destino.

Na homologação, o cadastro de acesso separa o **e-mail de identidade**, usado para reconhecimento institucional e licenças por domínio, do **e-mail de entrega**, usado somente para receber o código. Isso permite testar pessoas e permissões diferentes encaminhando todos os códigos para um único endereço controlado pelo proprietário. Em produção, os dois endereços normalmente serão iguais.

O ClassClavis é independente de Moodle e de qualquer outro AVA. Ele não administra salas, turmas, aulas, avaliações, notas, anotações ou relatórios pedagógicos: controla exclusivamente quem pode acessar quais ferramentas e até quando.

O usuário proprietário constitui a única exceção à validade temporal dos códigos pessoais: seu acesso ao ClassAtrium é global e sem vencimento. O segredo continua armazenado somente como hash, não pode ser recuperado em texto e permanece revogável. Professores e todas as demais pessoas continuam com data obrigatória.

### Tabela dos tempos de acesso

| Tempo | Valor | O que ele controla | O que acontece ao terminar |
| --- | --- | --- | --- |
| Código administrativo por e-mail | 10 minutos e um único uso | confirmação do e-mail do proprietário no ClassClavis | solicita-se outro código |
| Sessão administrativa — proprietário | permanente | painel do ClassClavis | não termina automaticamente; somente encerramento deliberado ou resposta excepcional a incidente |
| Código pessoal do proprietário | sem vencimento | entrada global no Atrium | não termina por data; pode ser revogado ou substituído |
| Código pessoal comum | data escolhida pelo proprietário | identidade e acesso inicial de outra pessoa | deixa de gerar sessões |
| Sessão do Atrium — proprietário | permanente | catálogo global e corredor de lançamento | não termina automaticamente e fica preservada no navegador do proprietário |
| Sessão do Atrium — demais pessoas | 10 minutos | catálogo e corredor de lançamento | o catálogo é bloqueado até nova identificação |
| Concessão para abrir ferramenta | 5 minutos | redirecionamento seguro até uma aplicação | a aplicação exige nova abertura pelo Atrium |
| Handoff do Puente | 10 minutos | retorno de um redirecionamento incompleto | a intenção pendente é descartada |
| Sessão própria de aplicação — proprietário | permanente | acesso global contínuo à ferramenta | não termina automaticamente |
| Sessão própria de aplicação — demais pessoas | até 8 horas | jornada contínua dentro da ferramenta | a ferramenta deve ser aberta outra vez pelo Atrium |
| Cache de leitura do Acervo | no máximo 60 segundos | reaproveitamento de verificação somente em leituras | ocorre nova verificação; alterações nunca usam o cache |
| Autorização de atividade | data explícita; sugestão técnica de 30 dias | capacidade específica naquela atividade | o professor precisa renovar a autorização |

Para professores e demais pessoas, uma licença longa não transforma a sessão técnica em licença: ela permite novas sessões enquanto continuar ativa, e as operações sensíveis continuam revalidando a autorização. O proprietário é a única exceção. Sua credencial, sua sessão administrativa, sua sessão do Atrium e suas sessões próprias nas aplicações protegidas não vencem automaticamente. A concessão de abertura continua valendo apenas cinco minutos, inclusive para o proprietário, porque ela serve somente para transportar a autorização até a aplicação. Os detalhes, o início de cada contagem e as regras de alteração estão em [Prazos, validades e janelas de segurança](https://github.com/rgbittencourt/classclavis/blob/main/docs/PRAZOS-E-VALIDADES.md).

Se o proprietário perder a credencial permanente, ela não pode ser lida novamente porque o banco guarda somente o hash. O procedimento correto é entrar administrativamente pelo código de e-mail de dez minutos e usar a substituição excepcional no ClassClavis. A nova credencial somente revoga as anteriores depois de ter sido entregue com sucesso. Tentativas comuns de gerar outra credencial são recusadas e não modificam a credencial vigente.

Os endereços das aplicações podem permanecer públicos no GitHub Pages ou na Vercel, mas conhecer o endereço não concede acesso. ClassAuthor, ClassAtelier, ClassAcervo e ClassPuente já consomem e validam no ClassClavis a concessão recebida do ClassAtrium antes de liberar suas áreas protegidas. A abertura direta mostra apenas a portaria padronizada. Aulas e cursos deliberadamente publicados continuam abertos para o Moodle e para estudantes; gestão, autoria, publicação, integração, relatórios e demais operações sensíveis exigem autorização.

O ClassPuente valida a concessão curta `activity.configure` e somente libera as funções de integração depois de confirmar assinatura, prazo, público, capacidade e licença vigente. A extensão realiza nova validação antes de solicitar autorizações persistentes para atividades. O handoff de dez minutos conserva apenas o destino necessário para concluir um redirecionamento; não é licença nem sessão da ferramenta.

ClassAuthor, ClassAtelier e ClassAcervo trocam a concessão de cinco minutos por uma sessão própria. Para o proprietário, essa sessão é permanente e fica em `localStorage`; para as demais pessoas, dura até oito horas e fica em `sessionStorage`, vinculada à aba. Operações sensíveis são revalidadas no servidor. No ClassAcervo, leituras podem reutilizar uma verificação por no máximo 60 segundos, mas qualquer alteração força validação imediata. Os endereços públicos de aulas e cursos continuam abertos para o Moodle e para estudantes.

### Portaria padronizada para acesso direto

Quando alguém digita ou salva o endereço de uma ferramenta protegida sem uma concessão válida, a aplicação não mostra a área de trabalho. Ela apresenta o logotipo da ferramenta, informa que o acesso é protegido pelo ClassClavis, explica que o endereço direto não concede licença e oferece o botão **Ir para o ClassAtrium**. As capturas abaixo foram produzidas nas aplicações publicadas em 5 de dezembro de 2026.

#### ClassAuthor

![Portaria de acesso do ClassAuthor](imagens/acesso-licenciado/classauthor-portaria.png)

#### ClassAtelier

![Portaria de acesso do ClassAtelier](imagens/acesso-licenciado/classatelier-portaria.png)

#### ClassAcervo

![Portaria de acesso do ClassAcervo](imagens/acesso-licenciado/classacervo-portaria.png)

#### ClassPuente

![Portaria de acesso do ClassPuente](imagens/acesso-licenciado/classpuente-portaria.png)

Ao entrar por um card ou por um botão interno entre ferramentas, a tela **Validando seu acesso** pode aparecer durante a troca segura. Se a licença estiver vigente, a aplicação abre normalmente. Se a validação falhar, a área protegida continua fechada e a portaria orienta a voltar ao ClassAtrium. Botões internos entre ferramentas seguem a mesma verificação e não criam atalhos fora do licenciamento.

## 9. Autorização de atividades ClassNotlibro

A habilitação do caderno pertence à atividade preparada pelo ClassAtelier, publicada pelo ClassAcervo e instalada pelo ClassPuente. O estudante continua sendo identificado pelo Moodle através do LTI; ele não precisa apresentar uma licença individual a cada anotação.

Para uma atividade nova:

1. o ClassAtrium solicita ao ClassClavis uma concessão de cinco minutos, limitada ao público `classpuente` e à capacidade `activity.configure`;
2. o ClassPuente entrega essa concessão localmente à Extensão ClassPuente, sem colocá-la no endereço do Moodle;
3. a extensão cria um identificador único da atividade e solicita ao ClassClavis uma concessão persistente `notebook.enable`;
4. `class_activity_id` e `classclavis_grant` são gravados como parâmetros personalizados da ferramenta externa;
5. o Moodle inclui os parâmetros no lançamento LTI assinado;
6. o ClassNotlibro revalida a concessão diretamente no ClassClavis antes de criar a sessão do estudante.

ClassSaga e ClassGradus são consumidores posteriores e independentes. O ClassSaga pode receber indicadores autorizados e o ClassGradus somente evidências avaliativas explicitamente definidas. Habilitar o ClassNotlibro não concede a nenhum deles acesso automático a textos privados, post-its ou desenhos.

O ClassSaga é exclusivamente docente. Estudantes nunca recebem sessão, tela, rota ou capacidade nessa ferramenta. Durante o prazo operacional, somente professor ou tutor com papel docente válido na própria turma pode consultar relatórios. Depois da retenção, agregados somente podem permanecer com pelo menos dez estudantes distintos; recortes internos exigem cinco e não podem permitir dedução por diferença. A aprovação desses parâmetros não ativa coleta nem armazenamento.

Atividades criadas antes desse contrato permanecem identificadas como `legacy_unverified` até uma migração explícita. Desde a Extensão ClassPuente `0.6.2`, o professor pode abrir a configuração da ferramenta externa e usar **Migrar atividade com ClassPuente** ou **Adicionar data com ClassPuente**. A extensão:

1. recusa configurações parciais ou ambíguas;
2. acrescenta `class_activity_id`, `classclavis_grant` e `period_end` quando faltam autorização e data, ou somente `period_end` quando a autorização já existe;
3. preserva nome, conteúdo, notas, visibilidade e parâmetros anteriores;
4. deixa o salvamento final sob controle do professor no formulário Moodle.

O procedimento foi validado na atividade oculta `141901` do curso-laboratório `LAB-CADERNO-LTI-TGE-2026`. A Extensão `0.6.2` preservou o nome e a autorização, acrescentou exatamente um `period_end=2026-12-20` e deixou o salvamento sob confirmação do professor. Após salvar, o ClassNotlibro abriu incorporado e registrou o recurso LTI `430`, o identificador estável `classnotlibro:moodle-ifsc-edu-br:cm-141901` e o prazo até `20/12/2027`. A simulação consolidada passou de sete para seis atividades sem data oficial, com zero elegíveis e zero remoções. O curso de produção `PCT0111` não foi acessado.

Depois dessa validação individual, houve autorização explícita para migrar as seis atividades restantes do curso-laboratório: `141907`, `141908`, `141909`, `141910`, `141911` e `144396`. Cada formulário foi inspecionado, recebeu exatamente um `period_end=2026-12-20`, preservou nome e parâmetros anteriores e abriu o ClassNotlibro após salvar. As cinco atividades antigas sem autorização receberam uma autorização própria; a atividade `144396` preservou a autorização existente.

Ao final, o cadastro assinado continha os oito recursos LTI `430`, `431`, `432`, `433`, `434`, `435`, `446` e `447`, todos dentro do prazo até `20/12/2027`. A simulação consolidada mostrou **zero atividades sem data oficial**, **zero atividades ou cadernos elegíveis** e **zero remoções**. O curso de produção não foi acessado.

## 10. E-mail transacional na homologação

O ClassClavis envia códigos reais pelo Resend. A chave permanece somente como segredo protegido no Worker e o modo obrigatório de entrega impede que um código seja tratado como enviado quando o provedor falha.

Enquanto não houver um domínio próprio sob controle do projeto, o remetente de homologação permanece `ClassClavis <onboarding@resend.dev>`. Esse endereço serve apenas para testes controlados e não deve ser apresentado como remetente definitivo. A troca exige um domínio próprio, registros DNS verificados pelo Resend e atualização de `EMAIL_FROM`; o domínio institucional `ifsc.edu.br` só pode ser usado com participação da equipe responsável pelo DNS do IFSC.

A recomendação de nome, registrador, organização de subdomínios, titularidade e roteiro de implantação está registrada em [Estratégia de domínio e e-mail](ESTRATEGIA-DE-DOMINIO-E-EMAIL.md). Nenhuma compra foi autorizada ou realizada.

## 11. Administração de acessos no ClassClavis

O proprietário global pode editar, suspender, reativar ou revogar registros sem apagar o histórico de auditoria. O próprio proprietário é protegido: possui acesso global, integral e sem vencimento, não depende de licença e não pode ser suspenso pela interface.

### Instituição inteira

Para liberar ferramentas a uma instituição inteira, não é necessário cadastrar câmpus:

1. cadastre a instituição e informe um ou mais domínios de e-mail reconhecidos;
2. emita uma licença de escopo **Instituição**;
3. toda pessoa ativa cuja identidade possua um e-mail pertencente a um desses domínios recebe as ferramentas escolhidas até a validade definida.

Não existe importação de lista no cadastro da instituição. Os domínios podem ser separados por vírgula, ponto e vírgula ou espaço. O domínio é um critério de autorização depois que a identidade e o e-mail da pessoa forem conhecidos pelo ClassClavis; ele não substitui a autenticação nem permite que alguém obtenha acesso apenas digitando um endereço de e-mail.

Se uma autorização antes valia somente para um câmpus e deve passar a valer para toda a instituição, emita uma licença de escopo **Instituição** e revogue a licença anterior de escopo **Câmpus**. Não é necessário excluir o câmpus nem retirar as pessoas de seus vínculos: membros de um câmpus também são membros da instituição.

### Somente um câmpus

Para limitar a concessão a uma unidade:

1. cadastre o câmpus dentro da instituição;
2. importe a lista no cartão daquele câmpus;
3. emita uma licença de escopo **Câmpus**;
4. somente os membros ativos vinculados àquela unidade recebem a autorização.

A importação CSV existe somente no escopo de câmpus, porque é nesse caso que o ClassClavis precisa distinguir quais pessoas daquela instituição pertencem à unidade autorizada.

O CSV usa as colunas `nome,email,papel`. Os papéis preferenciais estão em português:

- `professor` — docente ou formador;
- `estudante` — aluno ou participante;
- `gestor_campus` — responsável por uma unidade;
- `gestor_instituicao` — responsável institucional;
- `auditor` — consulta de registros autorizados.

Exemplo:

```csv
nome,email,papel
Maria da Silva,maria@ifsc.edu.br,professor
João Souza,joao@ifsc.edu.br,estudante
Ana Lima,ana@ifsc.edu.br,gestor_campus
```

As formas técnicas antigas (`teacher`, `student`, `campus_manager` e `institution_admin`) continuam aceitas apenas para compatibilidade.

### Correções e revogações

- **Instituições e câmpus:** editar nome e domínios; suspender, reativar ou excluir.
- **Pessoas:** corrigir nome, e-mail, papel e vínculo; suspender, reativar ou excluir, exceto o proprietário global protegido.
- **Convites:** usar como modelo, revogar e gerar outro; um convite já compartilhado não é alterado silenciosamente.
- **Acessos ao Atrium:** alterar ferramentas e validade ou revogar.
- **Identidades externas:** vincular ou desvincular sem revelar o identificador original.
- **Licenças:** alterar ferramentas e validade ou revogar. Para trocar o escopo ou destinatário, revogue e emita uma nova licença.

Suspensão e revogação bloqueiam a autorização, mas preservam os registros necessários à segurança e à auditoria. A exclusão administrativa oculta o cadastro operacional, revoga concessões relacionadas e mantém somente a trilha mínima de auditoria.
