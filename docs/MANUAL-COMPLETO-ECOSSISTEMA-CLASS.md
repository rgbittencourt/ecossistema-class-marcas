# Manual Completo do Ecossistema Class

**Versão do manual:** 1.5.0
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

| Ferramenta | Versão | Finalidade | Manual |
|---|---:|---|---|
| ClassAuthor | `1.22.0` | Planejar e gerar aulas | [Abrir](https://classauthor.vercel.app/manual/index.html#author) |
| ClassAtelier | `1.38.1` | Editar, compor e finalizar aulas | [Abrir](https://rgbittencourt.github.io/classatelier/manual/) |
| ClassAcervo | `1.7.1` | Organizar e publicar materiais | [Abrir](https://rgbittencourt.github.io/classacervo/manual/) |
| ClassPuente | `0.9.1` | Integrar publicações ao Moodle e LTI | [Abrir](https://github.com/rgbittencourt/classpuente#readme) |
| ClassNotlibro | `0.4.2` | Anotações privadas sobre as aulas | [Abrir](https://github.com/rgbittencourt/classnotlibro#readme) |
| ClassSaga | `0.6.1` | Relatórios e trajetórias | [Abrir](https://github.com/rgbittencourt/classsaga/blob/main/docs/MANUAL-USO.md) |
| ClassClavis | `0.15.0` | Autorizar quem pode usar cada ferramenta e até quando | [Abrir aplicação](https://classclavis-homologacao.rogerio-bittencourt-1a9.workers.dev/) · [Administração](https://github.com/rgbittencourt/classclavis/blob/main/docs/administracao.md) |
| ClassGradus | `0.1.0-alpha.1` | Avaliações e notas | Em preparação |
| ClassElenchos | `0.1.0-alpha.1` | Exercícios e quizzes | Em preparação |
| ClassAtrium | `0.13.0` | Portal do ecossistema | [Abrir](https://rgbittencourt.github.io/classatrium/) |

## 3. Percurso de produção

1. No **ClassAuthor**, o professor planeja objetivos, percurso, fontes e estrutura da aula.
2. A aula segue para o **ClassAtelier**, onde recebe acabamento visual e pode ter o ClassNotlibro habilitado.
3. O **ClassAcervo** organiza o curso, publica os arquivos no GitHub e preserva os projetos editáveis.
4. O **ClassPuente** prepara a integração com a sala Moodle, inclusive LTI quando necessário.
5. O estudante acessa a aula. Se habilitado, o **ClassNotlibro** mantém suas anotações privadas.
6. Interações pedagógicas alimentam o **ClassSaga**, sempre respeitando as regras de privacidade.
7. Atividades criadas no **ClassElenchos** e administradas pelo **ClassGradus** completam o ciclo avaliativo.
8. O **ClassClavis** controla quem pode acessar cada ferramenta; o **ClassAtrium** apresenta somente o que foi autorizado.

## 4. Versionamento

Todas as ferramentas usam Versionamento Semântico `MAJOR.MINOR.PATCH`. Pré-lançamentos usam sufixos como `-alpha.1` ou `-beta.1`. Cada publicação deve sincronizar código, rodapé, changelog, catálogo do ClassAtrium e etiqueta Git.

## 5. Interface e identidade

O ClassAuthor é a referência integral de interface. Consulte o [Padrão de Interface](PADRAO-DE-INTERFACE.md) e o [Checklist de Conformidade](CHECKLIST-DE-CONFORMIDADE.md) antes de publicar qualquer alteração.

## 6. Privacidade e dados

- anotações textuais do estudante são privadas;
- relatórios podem indicar tipo, momento e localização da interação sem expor o texto privado;
- credenciais e tokens nunca devem aparecer em URLs públicas, repositórios ou relatórios;
- coleta de eventos deve ser mínima, explicável e vinculada a uma finalidade pedagógica;
- exclusão, retenção e manutenção devem ser documentadas por aplicação.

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
6. decisões permitidas e negadas são registradas para auditoria, sem armazenar senhas, conteúdo pedagógico ou textos privados.

O ClassClavis é independente de Moodle e de qualquer outro AVA. Ele não administra salas, turmas, aulas, avaliações, notas, anotações ou relatórios pedagógicos: controla exclusivamente quem pode acessar quais ferramentas e até quando.

Durante a homologação, os links diretos permanecem ativos para permitir testes e não quebrar integrações existentes. A exigência da concessão será habilitada ferramenta por ferramenta, começando pelas áreas administrativas. Aulas públicas podem continuar abertas quando essa for uma decisão pedagógica; recursos privados, relatórios, gestão, publicação e dados de estudantes devem exigir autorização.
