# Referência de design do ClassAuthor

**Aplicação observada:** ClassAuthor `2.0.0`
**Situação:** interface principal de produção  
**Registro:** 5 de dezembro de 2026  
**Finalidade:** documentar o desenho criado inicialmente como proposta pelo ManusAI e adotado como referência para a evolução visual do Ecossistema Class.

## 1. Decisão

O redesenho não é mais uma experiência paralela. Ele é a interface principal do ClassAuthor. A aplicação não deve apresentar “teste”, “nova proposta” ou expressão equivalente no título da aba, na capa, no cabeçalho, no rodapé ou nos manuais.

A numeração `2.0.0` comunica uma nova geração da experiência do produto. Ela não rompe os dados anteriores: projetos, rascunhos e backups da série `1.x` permanecem compatíveis e não precisam de conversão manual.

Essa decisão promove o desenho visual, mas não obriga ClassAtelier, ClassAcervo ou outra ferramenta a copiar a estrutura do ClassAuthor. O que será compartilhado é o sistema visual: cores, famílias tipográficas, hierarquia, densidade, campos, botões, cartões, estados, cabeçalho, rodapé e comportamento responsivo. A arquitetura de cada tela continuará adequada à função da ferramenta.

## 2. Avaliação do desenho

### Pontos fortes

- aparência institucional, editorial e profissional, sem imitar um painel administrativo genérico;
- hierarquia clara entre marca, contexto, tarefa principal e ações secundárias;
- uso equilibrado de marinho, dourado, coral e verde, sem depender de cores muito saturadas;
- títulos editoriais leves, combinados com textos funcionais compactos;
- campos, cartões e botões com dimensões consistentes;
- boa distinção entre planejamento, navegação, resultado e recuperação;
- capa capaz de explicar o percurso antes de solicitar uma ação;
- responsividade planejada para desktop, tablet e celular.

### Cuidados para a expansão

- não copiar a grade de três colunas para ferramentas que não precisam dela;
- não reduzir textos a `9px` ou `10px` quando forem conteúdo essencial ou instrução longa;
- manter contraste verificável, foco visível e alvos de toque adequados;
- preservar as cores sem criar tonalidades quase iguais em cada aplicação;
- evitar que títulos em fonte serifada sejam usados em todos os níveis;
- testar rolagem, cabeçalho fixo e rodapé em janelas baixas antes de publicar.

### Dívida técnica identificada

O ClassAuthor ainda carrega três camadas de estilo — `styles.css`, `modern-ui.css` e `studio-ui.css` — que redefinem alguns tokens em cascata. O resultado publicado é coerente, mas a futura criação de componentes compartilhados não deve copiar essas três folhas integralmente. Antes da migração ampla, os valores aprovados devem ser consolidados em uma camada comum do Ecossistema Class, mantendo folhas locais somente para a estrutura particular de cada aplicação.

## 3. Personalidade visual

A interface combina duas vozes:

1. **editorial:** títulos serenos, espaços amplos, dourado discreto e serifas;
2. **operacional:** textos diretos, controles compactos, superfícies brancas e hierarquia funcional.

O resultado pretendido é acadêmico e contemporâneo. Não deve parecer infantil, excessivamente tecnológico, corporativo genérico ou carregado de efeitos.

## 4. Paleta observada

| Função | Valor de referência | Aplicação |
|---|---:|---|
| marinho principal | `#162A43` | títulos, estrutura, ações primárias |
| texto funcional | `#27384C` | corpo e controles |
| texto secundário | `#6B7786` | ajuda, descrições e metadados |
| fundo do estúdio | `#F4F5F6` | canvas de trabalho |
| fundo editorial da capa | `#FAF9F6` | tela inicial |
| superfície | `#FFFFFF` | cartões, painéis e cabeçalho |
| borda funcional | `#E0E4E8` | separadores e contornos |
| dourado principal | `#B58B41` | ênfase editorial e progresso |
| dourado escuro | `#9A7941` | palavras editoriais e marca |
| coral de ação | `#E76F51` | destaque e navegação ativa |
| coral de texto | `#BF4C34` | sufixo da marca e alertas controlados |
| verde de estado | `#347866` | sucesso, conexão e etapas concluídas |
| verde suave | `#E4F1ED` | fundos de estado positivo |

O marinho e o dourado formam a identidade principal da capa. O coral é usado de maneira pontual para ação, navegação e assinatura da marca. O verde comunica estado ou apoio funcional; não deve competir com o coral como cor principal.

## 5. Tipografia

### Famílias

- **Inter**, Segoe UI ou Arial: interface, formulários, botões, tabelas e navegação;
- **Georgia** ou Times New Roman: títulos editoriais e destaques de leitura;
- **DM Mono** ou monoespaçada: etapas, rótulos curtos e metadados técnicos;
- **DM Sans + Newsreader Italic:** composição oficial da marca quando os arquivos compartilhados estiverem disponíveis.

### Escala observada

| Elemento | Tamanho | Peso | Entrelinha |
|---|---:|---:|---:|
| título principal da capa | `clamp(46px, 4.3vw, 68px)` | 400 | 1,06 |
| título do cartão de entrada | `32px` | 400 | aproximadamente 1,10 |
| título editorial interno | `29px` a `42px` | 400 | 1,05–1,12 |
| título de setor ou painel | `13px` a `16px` | 600 | 1,20 |
| texto introdutório | `15px` | 400 | 1,75 |
| texto funcional | `12px` a `14px` | 400 | 1,45–1,70 |
| botão | `10px` a `12px` | 600–700 | 1,00–1,25 |
| rótulo de campo | `11px` | 600–700 | 1,35 |
| ajuda ou metadado | `9px` a `10px` | 400–500 | 1,50–1,65 |
| eyebrow | `9px` a `11px` | 500–600 | 1,20 |

Títulos usam peso moderado. A hierarquia deve vir da família, do tamanho, da cor e do espaço, não do excesso de negrito.

## 6. Formas e dimensões

- campos principais: `44px` de altura e raio de `6px` a `10px`;
- botões principais: `42px` a `44px` de altura e raio de `6px` a `10px`;
- cartão de entrada: raio de `10px`, borda discreta e preenchimento de `28px`;
- painéis de trabalho: raio de `13px` a `16px`;
- cartões auxiliares: sombra baixa, difusa e pouco contrastada;
- cabeçalho do estúdio: aproximadamente `68px`;
- rodapé institucional: `38px`, conforme a norma compartilhada;
- foco de campo: contorno colorido e halo suave, nunca apenas mudança imperceptível da borda.

## 7. Capa de entrada

A capa usa uma grade editorial de duas colunas:

- à esquerda: marca, mensagem principal, explicação e percurso em três etapas;
- à direita: cartão funcional com a ação necessária;
- abaixo: créditos institucionais e autoria;
- em telas estreitas: uma única coluna, preservando conteúdo e ordem de leitura.

O título definitivo da aplicação é **ClassAuthor — Estúdio de autoria**. O subtítulo na assinatura interna é **estúdio de autoria pedagógica**.

## 8. Estúdio de trabalho

O espaço interno prioriza a tarefa em andamento:

- navegação e ações do projeto à esquerda;
- formulário e resultados no centro;
- navegação complementar e recuperação em área própria, recolhível quando necessário;
- cabeçalho compacto com marca, destinos e estado;
- setores recolhíveis para reduzir carga visual;
- resultado e revisão apresentados com hierarquia editorial própria.

Essa arquitetura é adequada ao ClassAuthor porque a ferramenta reúne planejamento extenso. No ClassAtelier, a prioridade será o canvas de edição e as ferramentas; no ClassAcervo, serão catálogo, cursos e ações de gestão.

## 9. Regra para as próximas aplicações

Antes de alterar ClassAtelier, ClassAcervo ou outra ferramenta:

1. inventariar suas telas e tarefas reais;
2. separar componentes compartilhados de componentes exclusivos;
3. aplicar os tokens e a tipografia desta referência;
4. criar protótipo responsivo sem remover funções existentes;
5. comparar visualmente desktop, tablet e celular;
6. validar acessibilidade, rolagem e estados de licença;
7. publicar como versão principal, sem rótulo de teste, depois da aprovação.

O ClassAuthor é a referência visual, não um molde rígido de distribuição de conteúdo.
