# Histórico de versões

Este repositório adota [Versionamento Semântico](https://semver.org/lang/pt-BR/).

## [1.32.0] — 2026-12-06

### Versões automáticas no ClassAtrium

- documenta a consulta automática da versão publicada por cada aplicação;
- explica a atualização dos cards na entrada e a cada cinco minutos;
- diferencia o cache visual de cinco minutos dos prazos de licença, credencial, concessão e sessão;
- registra o fallback para a última versão conhecida quando uma fonte estiver indisponível;
- sincroniza ClassAtrium `0.19.0` e ClassClavis `0.39.0`.

## [1.31.0] — 2026-12-06

### ClassAuthor 2.0.0

- registra o ClassAuthor `2.0.0` como nova geração da interface;
- preserva expressamente a compatibilidade com projetos, rascunhos e backups da série `1.x`;
- atualiza o Manual Completo, a norma de interface e a referência detalhada de design;
- sincroniza as versões ClassAtrium `0.18.3` e ClassClavis `0.38.5`.

## [1.30.0] — 2026-12-05

### Adicionado

- **pacote de implementação do ClassTilpass** em `ferramentas/classtilpass/`, no mesmo formato dos pacotes do ClassClavis e do ClassAtrium: `favicon.svg`, `favicon.ico` (16, 32 e 48 px), PNGs de favicon de 16, 32 e 48 px, `apple-touch-icon.png` de 180 px, ícones PWA de 192 e 512 px (`any` e `maskable`), `site.webmanifest`, `head.html`, `og-image.png`, logotipos horizontal e vertical (cores, monocromático e negativo, com texto em contornos), símbolos (cores, monocromático e negativo), tokens e `LEIA-ME.md`; gerador em `fonte/classtilpass/pacote.py`;
- **favicon de todas as ferramentas** em `ecossistema/<id>/`: `<id>-favicon.svg`, `<id>-favicon.ico` e `<id>-favicon-{16,32,48}.png`, seguindo `docs/PADRAO-DE-INTERFACE.md` §6.1 (o quadrado creme arredondado com o símbolo, nunca o símbolo transparente isolado); gerador em `fonte/favicons.py`;
- ClassTilpass na prancha geral `pranchas/marcas/marcas-do-ecossistema-class.png`.

### Alterado

- **cartões NFC** (modelos A e B, PNGs e PDF da gráfica): onze ferramentas, com o novo ícone do ClassElenchos e o ClassTilpass; colmeia do modelo B com onze hexágonos; lista do verso B em 6 + 5 linhas;
- símbolo do ClassTilpass: o contorno creme da peça passa a existir só no encaixe interno e não ultrapassa mais a borda do arco (visível antes sobre fundos brancos ou transparentes); ícones, logotipo, prancha da família e pranchas do ClassTilpass regenerados;
- pranchas do ClassTilpass: o favicon segue o padrão da família (quadrado creme), e o símbolo em uma cor sobre azul-marinho usa a peça creme com contorno azul;
- prancha de opções do ClassElenchos (`propostas/classelenchos/classelenchos-opcoes-de-logo.png`) marca a opção B como escolhida;
- `LEIA-ME.md` do pacote do ClassAtrium, do cartão NFC e o `README.md`: onze ferramentas, situação “Em planejamento” e arquivos de favicon.

## [1.29.0] — 2026-12-05

### Alterado

- **nova marca oficial do ClassElenchos: opção B** (“painel aceso com pergunta”). A janela do ateliê fica intacta, com caixilhos em cruz, e o painel aceso coral traz um «?» creme. Substitui a marca anterior, em que o sinal de interrogação ocupava a janela;
- `ecossistema/classelenchos/`: ícone (SVG e PNG de 512, 192, 96 e 48 px), símbolo e logotipo horizontal regenerados;
- prancha da família (`ecossistema-familia.svg/png`), prancha geral `pranchas/marcas/marcas-do-ecossistema-class.png` (com novo texto do ClassElenchos) e prancha principal do ClassTilpass, que mostra o ClassElenchos na família;
- gerador `fonte/classatrium/ecossistema.py`: novo desenho do ClassElenchos;
- `propostas/classelenchos/LEIA-ME.md`: registra a escolha da opção B; a marca anterior fica em `propostas/classelenchos/svg/classelenchos-marca-anterior-interrogacao.svg`.

## [1.28.0] — 2026-12-05

### Adicionado

- pranchas do ClassTilpass em `pranchas/classtilpass/`: logotipo principal, versões do logotipo (vertical, horizontal, monocromática, negativa e símbolo em uma cor), favicon e ícones de app, cores e tipografia; código em `pranchas/fonte/classtilpass-*.dc.html`;
- `ecossistema/classtilpass/classtilpass-favicon.svg`: versão reduzida para 16 a 48 px, só com o arco e a peça.

### Alterado

- o código das pranchas de opções do ClassTilpass passa de `pranchas/fonte/` para `propostas/classtilpass/fonte/`, para não ser confundido com as pranchas oficiais.

## [1.27.0] — 2026-12-05

### Adicionado

- marca oficial do **ClassTilpass** (norueguês *tilpasse*, “adaptar”), ferramenta de adaptação de materiais, atividades e avaliações já existentes por barreira de aprendizagem: a janela do ecossistema com caixilhos em cruz e o quadrante inferior direito substituído por uma peça de quebra-cabeça coral, que se encaixa no lugar (opção C1);
- `ecossistema/classtilpass/`: ícone (SVG e PNG de 512, 192, 96 e 48 px), símbolo e logotipo horizontal (SVG com texto em contornos e PNG);
- ClassTilpass no catálogo `ecossistema.json`, com a nova situação “Em planejamento”;
- `propostas/classtilpass/`: registro das opções avaliadas (A a L e variações C1 a C3), com o código das pranchas em `pranchas/fonte/classtilpass-*.dc.html`.

### Alterado

- prancha da família (`ecossistema-familia.svg/png`) passa a ter onze ferramentas, em grade de 6 × 2;
- gerador `fonte/classatrium/ecossistema.py`: desenho do ClassTilpass, situação “em-planejamento”, grade de 6 colunas e localização dos símbolos do ClassClavis e do ClassAtrium na estrutura deste repositório.

## [1.26.0] — 2026-12-05

### Adicionado

- `propostas/classelenchos/`: sete propostas alternativas de símbolo para o ClassElenchos (A a G), em SVG, com prancha de comparação em PNG e `LEIA-ME.md`; a marca oficial em `ecossistema/classelenchos/` não muda;
- código da prancha em `pranchas/fonte/classelenchos-opcoes.dc.html`.

## [1.25.0] — 2026-12-05

### Design de produção

- promove o redesenho do ClassAuthor `1.25.2` a referência principal, sem identificação de teste;
- registra avaliação visual, paleta, tipografia, escala, pesos, espaçamentos, formas, dimensões e comportamento responsivo;
- diferencia o sistema visual compartilhado da arquitetura particular de cada ferramenta;
- registra a consolidação futura das camadas CSS antes da atualização do ClassAtelier, ClassAcervo e demais aplicações;
- atualiza a norma de interface para `1.4.0`.

## [1.24.0] — 2026-12-05

### Documentado e verificado

- versões e estados publicados de ClassAuthor, ClassAtelier, ClassAcervo, ClassPuente, ClassClavis e ClassAtrium;
- separação detalhada entre licença, credencial, concessão de abertura, sessão da aplicação, cache, retenção, RPO e RTO;
- permanência exclusiva das sessões do proprietário e prazos temporários aplicáveis às demais pessoas;
- fluxo atual das portarias, da tela “Validando seu acesso” e da navegação licenciada entre aplicações;
- quatro capturas produzidas diretamente das aplicações publicadas em 5 de dezembro de 2026;
- política de privacidade e recuperação atualizada para a versão `0.5`, mantendo período letivo + 365 dias, auditoria de 18 meses, backups de 90 dias, RPO de 24 horas e RTO de até dois dias úteis.

## [1.23.0] — 2026-12-04

### Adicionado

- cartão NFC de acesso ao Ecossistema Class em dois modelos (A, azul-marinho Class; B, grafite INOVALAB), frente e verso, em `cartoes/ecossistema-class/`;
- PDF de 4 páginas pronto para a gráfica, com 2 mm de sangria, e PNGs a 300 dpi no tamanho final e com sangria;
- instruções para a gráfica (especificação, ordem das páginas, mensagem pronta e perguntas antes do pedido) no `LEIA-ME.md` do cartão;
- gerador `fonte/cartoes.py` e código das faces em `cartoes/fonte/`.

## [1.22.0] — 2026-12-04

### Implementado

- sessão de aplicação de até oito horas no ClassClavis;
- ClassAcervo definido como segunda CAPA administrativa protegida;
- revalidação obrigatória antes de alterações no GitHub;
- separação explícita entre a ferramenta de gestão licenciada e as páginas públicas de cursos e aulas.
- tabela de fácil leitura para todos os tempos de acesso e referência canônica com início, finalidade, vencimento, retenção, RPO e RTO.

## [1.21.0] — 2026-12-04

### Implementado

- ClassPuente definido como primeira CAPA protegida pelo ClassClavis;
- acesso direto limitado à portaria, com retorno ao ClassAtrium;
- validação de assinatura, prazo, público, capacidade e licença vigente antes de liberar a interface;
- segunda validação preservada nas operações sensíveis da extensão.

## [1.20.2] — 2026-12-03

### Corrigido

- ClassAtrium registrado com logo, versão, descrição e manual no próprio catálogo;
- ClassAtrium e ClassNotlibro classificados como `Disponível`, removendo o estado piloto desatualizado.

## [1.20.1] — 2026-12-03

### Alterado

- acesso pessoal do proprietário definido como global e sem vencimento;
- código permanente continua irreversível no banco e revogável pela administração;
- validade obrigatória preservada para professores e todas as demais pessoas.

## [1.20.0] — 2026-12-03

### Implementado e documentado

- contrato do gateway de lançamento entre ClassAtrium `0.16.0` e ClassClavis `0.31.0`;
- nova decisão de licença a cada abertura de card, com URL oficial escolhida no servidor e concessão assinada de cinco minutos;
- distinção explícita entre proteger o fluxo pelo portal e bloquear uma origem pública;
- implantação gradual registrada: cada ferramenta ainda deverá validar a concessão antes de liberar suas operações sensíveis.

## [1.19.4] — 2026-12-03

### Corrigido

- estudante descrito como usuário somente da aula Moodle e do caderno incorporado quando habilitado pelo professor;
- exportação discente removida do ClassNotlibro `0.12.2` e dos avisos de retenção;
- relatórios do ClassNotlibro reafirmados como exclusivamente docentes, com bloqueio `403` para estudante.

## [1.19.3] — 2026-12-03

### Aprovado

- ClassSaga exclusivamente docente, sem sessão, tela ou rota para estudantes;
- parâmetros conservadores do piloto, com mínimo de dez estudantes no agregado permanente e cinco em recortes internos;
- atendimento aos direitos do estudante por canal institucional ou ferramenta de origem, sem acesso ao ClassSaga;
- coleta, armazenamento e exclusão real mantidos desativados.

## [1.19.2] — 2026-12-03

### Documentado

- ClassSaga `0.7.0` registrado como publicado e contrato minimizado `0.8.0` como preparação local;
- separação explícita entre indicadores do ClassSaga e eventos avaliativos do ClassGradus;
- ingestão, armazenamento e limiar de anonimização mantidos pendentes de aprovação.
- situação corrigida: oito ferramentas em produção; somente ClassSaga e ClassGradus no início da implementação.

## [1.19.1] — 2026-12-03

### Documentado

- ClassSaga `0.7.0` identificado como preparação local, sem confundi-lo com a versão `0.6.3` publicada;
- continuidade preserva as dez ferramentas e não declara coleta real antes da aprovação das regras específicas.

## [1.19.0] — 2026-12-03

### Validado

- migração das seis atividades restantes do curso-laboratório com `period_end=2026-12-20`;
- cadastro assinado completo para os recursos LTI `430`–`435`, `446` e `447`;
- simulação consolidada final com zero atividades sem data oficial, zero elegíveis e zero remoções.

### Segurança

- migração executada somente após autorização explícita e limitada ao curso-laboratório;
- nomes, parâmetros existentes e autorizações válidas foram preservados; o curso de produção não foi acessado.

## [1.18.0] — 2026-12-03

### Adicionado

- ClassPuente sincronizado com `0.11.2` e Extensão ClassPuente com `0.6.2`;
- migração controlada de `period_end` para atividades legadas já autorizadas;
- validação real da atividade oculta `141901`, recurso LTI `430`, com prazo até `20/12/2027`.

### Segurança

- parâmetros e autorização existentes preservados, data validada e salvamento mantido sob confirmação do professor;
- pendências sem data reduzidas de sete para seis, com zero exclusões.

## [1.17.0] — 2026-12-03

### Adicionado

- ClassNotlibro sincronizado com a versão `0.12.1`;
- simulação consolidada de retenção por curso, ainda exclusivamente em `dry-run`;
- validação real com oito atividades, sete sem data oficial, recurso `447` dentro do prazo e zero remoções.

### Segurança

- consulta consolidada limitada ao curso da sessão LTI docente, sem estudantes ou conteúdo privado;
- registro técnico do cadastro de datas excluído da contagem de atividades pedagógicas.

## [1.16.0] — 2026-12-03

### Adicionado

- ClassNotlibro sincronizado com a versão `0.11.0`;
- cadastro persistente de datas por atividade alimentado somente por lançamento LTI assinado;
- consulta docente somente leitura e separada dos cadernos dos estudantes;
- validação real do recurso `447`, com fim do período em `20/12/2026` e data-limite em `20/12/2027`.

### Segurança

- documentação registra ausência de edição manual, rejeição de datas inválidas e separação completa entre o cadastro técnico e o conteúdo privado.

## [1.15.0] — 2026-12-03

### Adicionado

- ClassNotlibro sincronizado com a versão `0.10.0`;
- simulação administrativa de expurgo limitada à atividade LTI autenticada;
- explicação do escopo, dos totais agregados e das proteções obrigatórias;
- validação real na atividade oculta `144412`, com prazo até `20/12/2027`, zero elegíveis e zero remoções.

### Segurança

- documentação explicita `dry-run`, `deletesPerformed: 0`, ausência de identificação de estudantes e inexistência de rota administrativa destrutiva.

## [1.14.0] — 2026-12-03

### Adicionado

- ClassNotlibro sincronizado com a versão `0.9.0`;
- aviso prévio nos 90 dias anteriores à data-limite do caderno;
- reforço de urgência nos últimos 30 dias e orientação explícita para exportação;
- explicação de que 90 e 30 dias são janelas de comunicação, não novos prazos de retenção.

### Segurança

- documentação mantém explícito que o aviso não executa nem agenda exclusão automática e não compartilha conteúdo privado.

## [1.13.0] — 2026-12-03

### Adicionado

- ClassNotlibro sincronizado com a versão `0.8.0`;
- exclusão antecipada do próprio caderno pelo estudante, limitada à atividade da sessão LTI autenticada e protegida pela confirmação literal `EXCLUIR MEU CADERNO`;
- comprovante mínimo de exclusão por 18 meses, sem texto privado, post-it, desenho ou token;
- evidência da validação real na atividade oculta `144412`: mensagem de sucesso e contadores zerados mesmo após recarregar.

### Alterado

- pendências da política reduzidas ao aviso prévio e à exclusão administrativa por turma ou período; a exclusão individual pelo titular já está implementada e validada.

## [1.12.1] — 2026-12-03

### Atualizado

- ClassNotlibro sincronizado com a versão `0.7.0`;
- exportação pelo próprio estudante documentada como funcionalidade implantada e validada;
- arquivo portátil descrito com conteúdo do caderno, eventos pessoais, contexto da atividade e prazo de retenção;
- pendências da política reduzidas ao aviso prévio e à exclusão segura, sem acesso a cadernos de terceiros.

## [1.12.0] — 2026-12-03

### Atualizado

- versões sincronizadas para ClassClavis `0.30.0`, ClassPuente `0.11.0` e ClassNotlibro `0.6.3`;
- primeira etapa do expurgo real documentada como operação manual, autenticada, confirmada e limitada a desafios encerrados há mais de 30 dias e sessões administrativas encerradas há mais de 90 dias;
- backup anterior, execução com zero registros elegíveis e preservação integral da auditoria registrados;
- demais categorias mantidas em `dry-run`, sem agendamento automático e dependentes de nova autorização explícita.

## [1.11.3] — 2026-12-03

### Atualizado

- identificadores de entrega de e-mail aprovados por 180 dias;
- cópia local aprovada pelo período letivo mais 365 dias, com exclusão antecipada e limpeza em dispositivos institucionais compartilhados;
- marcações de exclusão e versões antigas aprovadas por 90 dias após sincronização confirmada;
- explicações e limites técnicos documentados; exclusões automáticas continuam desativadas.

## [1.11.2] — 2026-12-03

### Atualizado

- desafios de login aprovados por 30 dias após encerramento;
- sessões administrativas aprovadas por 90 dias após encerramento;
- convites, autorizações de acesso, autorizações de atividade e licenças revogadas aprovados por 180 dias após encerramento ou revogação;
- explicações em linguagem simples adicionadas para cada prazo técnico;
- exclusão automática permanece desativada e depende de nova autorização explícita.

## [1.11.1] — 2026-12-03

### Atualizado

- cadernos e eventos detalhados definidos para o período letivo mais 365 dias na homologação;
- auditoria do ClassClavis definida em 18 meses;
- backups definidos em 90 dias, com `RPO` de 24 horas e `RTO` de até dois dias úteis;
- permanência de agregados condicionada à anonimização efetiva e à proteção contra reidentificação;
- explicação didática de cada parâmetro, seu objetivo, início da contagem, exemplo e consequência operacional;
- prazos técnicos ainda não aprovados mantidos explicitamente como proposta, sem ativar exclusão automática.

## [1.11.0] — 2026-12-03

### Adicionado

- inventário de dados atuais do ClassClavis e do ClassNotlibro;
- minuta central de privacidade, retenção, exclusão, backup, recuperação e incidentes;
- prazos operacionais propostos para a homologação, explicitamente pendentes de aprovação;
- separação entre conteúdo privado, indicadores do ClassSaga e evidências do ClassGradus;
- plano de implementação sem exclusão automática ou ampliação de coleta nesta etapa.

## [1.10.1] — 2026-12-03

### Adicionado

- estratégia de domínio e e-mail do Ecossistema Class;
- recomendação principal de `ecossistemaclass.com.br` e alternativas de nome;
- comparação entre Registro.br e Cloudflare Registrar;
- organização recomendada de subdomínios, remetente transacional e governança de titularidade;
- roteiro condicionado a nova autorização explícita antes de qualquer compra.

## [1.10.0] — 2026-12-03

### Atualizado

- versões sincronizadas para ClassClavis `0.28.0`, ClassAtrium `0.15.1`, ClassPuente `0.10.5` e ClassNotlibro `0.6.1`;
- migração assistida de atividades `legacy_unverified` pela Extensão ClassPuente `0.5.5` documentada;
- validação da atividade legada oculta `141901` no curso-laboratório registrada sem acesso ao curso de produção;
- envio real pelo Resend e limitação temporária do remetente `onboarding@resend.dev` documentados;
- inventário do ecossistema atualizado em 3 de dezembro de 2026.

## [1.9.0] — 2026-12-03

### Atualizado

- versões sincronizadas para ClassClavis `0.27.0`, ClassAtrium `0.15.0`, ClassPuente `0.10.0` e ClassNotlibro `0.6.0`;
- fluxo de concessão curta `activity.configure` entre ClassAtrium, ClassClavis e ClassPuente documentado;
- emissão segura de `class_activity_id` e `classclavis_grant` dentro do formulário Moodle registrada;
- responsabilidades posteriores de ClassSaga e ClassGradus separadas do conteúdo privado do ClassNotlibro.

## [1.8.0] — 2026-12-02

### Atualizado

- ClassClavis 0.21.0 preparado para entrega transacional de códigos por e-mail;
- ClassAtrium 0.14.1 passou a ocultar integralmente o catálogo sem concessão válida;
- documentada a separação entre e-mail de identidade e e-mail de entrega durante os testes.

## [1.7.0] — 2026-12-02

### Atualizado

- ClassClavis sincronizado com a versão 0.20.0;
- instituições passaram a ser reconhecidas exclusivamente por um ou mais domínios de e-mail;
- importação CSV reservada ao recorte opcional por câmpus;
- documentadas a exclusão direta, a proteção do proprietário e a separação entre domínio e autenticação.

## [1.6.1] — 2026-12-02

### Atualizado

- ClassClavis sincronizado com a versão 0.19.0;
- documentada a ampliação de licença de câmpus para instituição inteira;
- documentada a exclusão administrativa protegida.

## [1.6.0] — 2026-12-02

### Atualizado

- administração completa do ClassClavis 0.18.0 documentada;
- concessão para instituição inteira diferenciada da concessão por câmpus;
- papéis da importação CSV padronizados em português;
- regras de edição, suspensão, reativação e revogação registradas.

## [1.5.0] — 2026-12-02

### Atualizado

- ClassClavis 0.15.0 definido estritamente como controlador de acesso às ferramentas, independente de Moodle ou AVA;
- ClassAtrium 0.13.0 documentado com validação de código pessoal e catálogo autorizado;
- descrito o fluxo real de autorização, hash do código e concessão temporária.

## [1.4.2] — 2026-12-02

### Atualizado

- Manual Completo sincronizado com o ClassAtrium 0.12.1 após o reforço da separação entre capa e catálogo.

## [1.4.1] — 2026-12-02

### Atualizado

- Manual Completo sincronizado com o ClassAtrium 0.12.0 e seu fluxo separado entre capa e catálogo.

## [1.4.0] — 2026-12-02

### Adicionado

- padrão oficial de capa e tela de entrada derivado do ClassAuthor 1.22.1;
- especificações de composição, tipografia, cores, proporções, cartão funcional e responsividade;
- classes reutilizáveis `.class-entry` no shell compartilhado.

### Atualizado

- Manual Completo sincronizado com ClassAtrium 0.11.0 e ClassClavis 0.14.0.

## [1.3.4] — 2026-12-02

### Alterado

- Manual Completo sincronizado com o ClassNotlibro `0.4.2`, incluindo a aplicação do rodapé oficial na página institucional e na camada exibida sobre as aulas.

## [1.3.3] — 2026-12-02

### Alterado

- barra inferior oficial consolidada a partir do ClassAtelier v1.38.2;
- geometria, cores, logos, divisores, responsividade e tipografia documentados como contrato comum;
- fonte funcional do rodapé isolada como `ClassFooterGeist`, evitando diferenças causadas pelas fontes internas dos aplicativos.

## [1.3.2] — 2026-12-01

### Alterado

- versões e padrão visual sincronizados para ClassAcervo 1.7.1, ClassPuente 0.9.1, ClassNotlibro 0.4.1, ClassClavis 0.13.1 e ClassAtrium 0.10.2.

## [1.3.1] — 2026-12-01

### Corrigido

- endereço do ClassClavis alterado do endpoint técnico de saúde para a interface web publicada;
- versões do ClassClavis (`0.13.0`) e do ClassAtrium (`0.10.1`) sincronizadas no Manual Completo.

## [1.3.0] — 2026-12-01

### Adicionado

- fluxo oficial de acesso ClassAtrium → ClassClavis → aplicação;
- política de transição para proteção dos links diretos sem interromper a homologação.

### Alterado

- versões de ClassAcervo, ClassPuente, ClassNotlibro e ClassAtrium sincronizadas no Manual Completo.

## [1.2.1] — 2026-12-01

### Corrigido

- versões do ClassClavis e do ClassAtrium sincronizadas no Manual Completo após suas novas publicações.

## [1.2.0] — 2026-12-01

### Adicionado

- Manual Completo do Ecossistema Class como ponto central de orientação;
- inventário de versões semânticas e links para manuais específicos;
- fluxo integrado entre autoria, edição, publicação, Moodle, anotações, avaliações, relatórios e licenças.

## [1.1.0] — 2026-12-01

### Adicionado

- ClassAuthor definido como referência integral de interface do ecossistema;
- assinatura compacta padronizada para cabeçalhos, com ícone, `Class` em peso 800 e sufixo editorial leve;
- paleta de superfícies, escala tipográfica, pesos, alturas e espaçamentos da interface;
- distinção entre logotipo oficial para comunicação e assinatura compacta para aplicações;
- tokens de canvas, superfícies, campos, textos e hierarquia tipográfica.

### Alterado

- exemplo reutilizável passa a reproduzir a composição do cabeçalho do ClassAuthor;
- fundo padrão das aplicações passa do papel editorial creme para o canvas cinza-claro do ClassAuthor.

## [1.0.0] — 2026-12-01

### Adicionado

- primeiro padrão formal de interface do Ecossistema Class;
- especificações normativas de cabeçalho, rodapé, logotipos, favicon, responsividade e acessibilidade;
- tokens CSS compartilhados;
- componentes reutilizáveis de cabeçalho e rodapé;
- página de referência para implementação e conferência visual;
- checklist de conformidade e regras de versionamento.

### Compatibilidade

- a etiqueta histórica `v2026.12.01` permanece preservada;
- a partir desta versão, todas as publicações usam exclusivamente `MAJOR.MINOR.PATCH`.
