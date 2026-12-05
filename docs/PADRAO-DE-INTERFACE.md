# Padrão de interface do Ecossistema Class

**Versão da norma:** 1.4.0<br>
**Responsável:** Prof. Rogério Bittencourt · INOVALAB — IFSC<br>
**Referência integral de interface:** ClassAuthor<br>
**Referência da barra inferior institucional:** ClassAtelier v1.38.2

## 1. Finalidade

Este documento define a identidade visual e estrutural compartilhada pelas aplicações do **Ecossistema Digital de Aprendizagem Class**. Ele deve orientar novos desenvolvimentos e correções de aplicações existentes, independentemente da hospedagem — GitHub Pages, Vercel, Cloudflare ou outra infraestrutura.

As palavras **DEVE**, **NÃO DEVE**, **RECOMENDA-SE** e **PODE** expressam, respectivamente, requisito obrigatório, proibição, boa prática e decisão específica de cada aplicação.

O padrão busca quatro resultados:

1. reconhecer imediatamente que a ferramenta pertence ao Ecossistema Class;
2. manter créditos institucionais e de autoria de maneira íntegra e legível;
3. oferecer navegação coerente, acessível e responsiva;
4. permitir evolução técnica sem descaracterizar cada aplicação.

## 2. Princípios

- **Unidade sem uniformidade rígida:** cabeçalho, rodapé, marca, tipografia e comportamento são comuns; ações e conteúdo central pertencem a cada ferramenta.
- **Conteúdo em primeiro lugar:** a interface deve ser limpa, discreta e profissional.
- **Marca oficial:** símbolos e logotipos vêm deste repositório; não devem ser redesenhados localmente.
- **Créditos permanentes:** autoria e vínculos institucionais não são elementos opcionais.
- **Acessibilidade desde a origem:** contraste, foco, semântica e uso móvel fazem parte do componente, não são ajustes posteriores.
- **Versionamento verificável:** interface, documentação e artefatos publicados devem informar versões compatíveis.

## 3. Identidade visual

O **ClassAuthor `1.25.2` é a referência integral de interface** para as aplicações do ecossistema. Isso inclui fundo, superfícies, tipografia, escala, peso, densidade, campos, botões, cabeçalho e hierarquia textual. As demais ferramentas podem organizar conteúdos diferentes, mas devem parecer integrantes do mesmo sistema. A análise completa do desenho de produção está em [Referência de design do ClassAuthor](REFERENCIA-DESIGN-CLASSAUTHOR.md).

### 3.1 Cores fundamentais

| Token | Valor | Uso principal |
|---|---:|---|
| `--class-marinho` | `#14213D` | texto principal, botões primários, estruturas e rodapé |
| `--class-rodape` | `#15233E` | fundo do rodapé compartilhado |
| `--class-coral` | `#E76F51` | ponto ativo e destaques controlados |
| `--class-coral-texto` | `#BF4C34` | sufixo do nome da ferramenta em fundo claro |
| `--class-amarelo` | `#F4B942` | luz, objetos e pequenos indicadores |
| `--class-dourado` | `#D3B56E` | filetes do cabeçalho e rodapé |
| `--class-creme` | `#FFF8ED` | fundo do ícone e superfícies claras especiais |
| `--class-papel` | `#FBF6EC` | fundo geral das páginas |
| `--class-canvas` | `#F4F5F6` | fundo de trabalho padrão, como no ClassAuthor |
| `--class-superficie` | `#FFFFFF` | painéis, cartões, cabeçalho e modais |
| `--class-campo` | `#FBFCFD` | campos de formulário e áreas secundárias |
| `--class-borda` | `#E5DCCB` | bordas e divisórias |
| `--class-borda-ui` | `#DFE4EA` | bordas funcionais da interface |
| `--class-texto-2` | `#4A5263` | texto secundário |
| `--class-texto-ui` | `#27384C` | texto funcional de alta legibilidade |
| `--class-texto-suave` | `#7E8998` | explicações, metadados e ajuda |
| `--class-sucesso` | `#27866D` | estado disponível ou conectado |

O canvas de aplicações de trabalho deve usar `--class-canvas`. O creme permanece reservado à identidade da marca, ícones, materiais editoriais e destaques intencionais. Painéis de conteúdo usam branco e campos usam `--class-campo`.

Não se deve criar uma nova tonalidade “parecida” quando um token já resolve a função. Variações necessárias devem ser registradas como novos tokens, com finalidade explícita.

### 3.2 Tipografia da marca

- **DM Sans:** interface, botões, textos funcionais e a palavra `Class`.
- **Newsreader:** títulos editoriais e o sufixo da ferramenta em itálico, como *Saga*, *Atrium* ou *Author*.
- **DM Mono:** rótulos curtos, subtítulos da marca, metadados e identificadores.

No logotipo tipográfico, `Class` usa DM Sans ExtraBold; o nome da aplicação usa Newsreader Italic e coral. Não se deve reproduzir o nome completo com uma única fonte ou um único peso.

### 3.3 Tipografia da interface

Para reproduzir a interface do ClassAuthor:

- **Inter**, com fallback para Segoe UI e Arial: textos funcionais, botões, menus, formulários e tabelas;
- **Georgia**, com fallback para Times New Roman: títulos editoriais, números de destaque e sufixos da assinatura compacta;
- **DM Mono**, com fallback monoespaçado: rótulos, etapas, metadados técnicos e identificadores.

| Elemento | Família | Tamanho de referência | Peso | Entrelinha |
|---|---|---:|---:|---:|
| texto-base | Inter | `12px` a `14px` | 400 | 1,45–1,70 |
| rótulo de campo | Inter | `11px` | 600 | 1,35 |
| ajuda/metadado | Inter | `9px` a `10px` | 400–500 | 1,50–1,65 |
| botão | Inter | `10px` a `12px` | 600–700 | 1 |
| título de painel | Inter | `13px` a `16px` | 600 | 1,20 |
| título editorial | Georgia | `29px` a `42px` | 400 | 1,05–1,12 |
| eyebrow/rótulo editorial | DM Mono | `9px` a `10px` | 500–600 | 1,20 |

Títulos não devem ser artificialmente pesados. O contraste hierárquico do ClassAuthor vem da combinação de família, tamanho, espaço e cor — não do uso indiscriminado de negrito.

## 4. Capa ou tela de entrada

A capa do **ClassAuthor 1.25.2** é a referência oficial para telas iniciais, autenticação, identificação e abertura de espaços de trabalho. ClassAtrium e ClassClavis constituem as primeiras implementações derivadas deste padrão.

### 4.1 Composição

- canvas `#F4F5F6`, sem ornamentos ou gradientes;
- contêiner central com largura máxima entre `1180px` e `1220px`;
- grade de duas colunas: conteúdo editorial flexível à esquerda e cartão funcional de `360px` à direita;
- espaçamento horizontal de `70px`, respiro superior de `72px` e inferior de `52px`;
- abaixo de `900px`, a grade passa a uma coluna sem perda de conteúdo;
- abaixo de `620px`, etapas passam a uma coluna e as margens laterais ficam em `12px`.

### 4.2 Coluna editorial

| Elemento | Especificação |
|---|---|
| eyebrow | DM Mono, `11px`, peso 500, caixa alta, `letter-spacing: .17em`, dourado `#9B793E` |
| título | Georgia, peso 400, `clamp(46px, 4.3vw, 68px)`, entrelinha 1,06, marinho `#14213D` |
| expressão em itálico | Georgia itálico, peso 400, dourado `#9A7941` |
| introdução | Inter, `15px`, entrelinha 1,75, cinza `#677383`, máximo de 60 caracteres por linha |
| etapas | três colunas, filete superior `#D6DCDF`, número em DM Mono e título em Inter `18px/700` |

O título DEVE ser curto e editorial. O itálico dourado destaca apenas a segunda ideia; ele não substitui o nome oficial da aplicação nem deve dominar a composição.

### 4.3 Cartão funcional

- largura de `360px`, fundo branco, borda `#E3E4E1`, raio de `10px` e `28px` de preenchimento;
- título em Georgia `32px/400`; descrição em Inter `11px`, entrelinha 1,6;
- rótulos de campos em Inter `11px/700`;
- campos e botões com `44px` de altura e raio de `6px`;
- botão primário marinho, texto branco e ação indicada por seta à direita;
- nota final separada por filete superior, em `10px`, para privacidade, identidade ou continuidade.

O cartão contém a ação real da ferramenta: identificação no ClassAtrium, acesso seguro no ClassClavis, criação de projeto no ClassAuthor ou função equivalente. Não deve ser usado como mero elemento decorativo.

### 4.4 Classes reutilizáveis

O arquivo `padroes/interface/class-shell.css` oferece as classes `.class-entry`, `.class-entry__copy`, `.class-entry__steps` e `.class-entry__card`. Aplicações podem acrescentar nomes locais, mas não devem alterar proporções, famílias tipográficas, cores ou pontos de quebra sem registrar uma exceção nesta norma.

## 5. Cabeçalho compartilhado

O cabeçalho de referência é o do **ClassAuthor**.

### 4.1 Estrutura obrigatória

1. superfície branca;
2. assinatura compacta da aplicação, à esquerda;
3. ações específicas da aplicação, à direita;
4. estado da sessão ou do serviço no extremo direito, quando aplicável;
5. filete inferior dourado de `1px`;
6. altura compacta e consistente de `68px` em desktop, admitindo até `72px` quando necessário.

O cabeçalho PODE ser fixo ou aderente ao topo. Se for fixo, o conteúdo deve receber compensação de altura e nunca ficar encoberto.

### 4.2 Assinatura compacta no cabeçalho

A composição de referência é exatamente a usada no ClassAuthor:

1. ícone oficial quadrado de `38 × 38px`;
2. espaço de `10px`;
3. `Class` em Inter ExtraBold 800, `22px`, espaçamento `−0,045em`;
4. sufixo da aplicação em Georgia Italic 400, `22px`, coral;
5. subtítulo abaixo, em Inter, `9px`, cor suave.

O conjunto deve ter altura visual aproximada de `42px`. A espessura de `Class` e a leveza do sufixo devem permanecer iguais em todas as aplicações. Não se deve ampliar o logotipo horizontal completo para simular um cabeçalho.

O logotipo horizontal oficial continua obrigatório em comunicação, capas, documentação e cartões de catálogo. A assinatura compacta é a apresentação específica da interface da aplicação.

### 4.3 Ações

- botões secundários: brancos, borda sutil e texto marinho;
- ação principal: fundo marinho, texto branco e, quando útil, ícone/logotipo do destino;
- ações devem descrever o destino ou resultado: `Abrir ClassAtelier`, não apenas `Abrir`;
- ícones não substituem rótulos nas ações principais;
- cada aplicação apresenta somente ações pertinentes ao seu fluxo.

O padrão não exige que todas as ferramentas tenham os mesmos botões. Exige que os botões existentes sigam a mesma linguagem visual e de interação.

### 4.4 Estado

Quando houver autenticação, licença, sincronização ou ambiente de demonstração, o estado deve combinar um ponto colorido e uma descrição textual. Cor isolada não é informação suficiente.

### 4.5 Responsividade

- abaixo de `900px`, ações menos importantes podem migrar para menu;
- abaixo de `620px`, reduzir espaçamentos, manter a marca legível e priorizar uma ação principal;
- o cabeçalho nunca deve sobrepor nome, avatar, estado ou botões;
- elementos podem quebrar em duas linhas, mas não podem sair da tela.

## 6. Rodapé compartilhado

O padrão normativo é a barra inferior do **ClassAtelier v1.38.2**. Todos os aplicativos devem reproduzir suas dimensões, cores, tipografia, logos, divisores, alinhamento e comportamento responsivo; mudam somente o nome, a versão, o link e os desenvolvedores da aplicação.

### 5.1 Estrutura obrigatória

O rodapé deve apresentar, nesta ordem lógica:

1. identificação do **Instituto Federal de Santa Catarina · Câmpus Florianópolis-Continente**;
2. separador vertical;
3. `DESENVOLVIDO PELO Prof. Rogério Bittencourt` ou `DESENVOLVIDO PELOS Profs. Nome & Nome`, conforme a autoria real do aplicativo;
4. identificação do **INOVALAB**;
5. separador vertical;
6. `O ClassNome integra o Ecossistema Digital de Aprendizagem Class · vX.Y.Z`;
7. link `GitHub ↗`, apontando diretamente para o repositório do aplicativo.

### 5.2 Aparência

- altura total fixa de `38px`, incluindo a borda devido a `box-sizing: border-box`;
- fundo azul-marinho `#14213D`;
- filete superior dourado `#D3B56E`, contínuo, com `2px`;
- preenchimento horizontal de `14px` e intervalo de `12px` entre os elementos;
- conteúdo centralizado horizontal e verticalmente;
- fonte funcional obrigatoriamente isolada como `ClassFooterGeist`, carregando o mesmo arquivo variável `Geist-VariableFont_wght.ttf` do ClassAtelier; isso impede que a tipografia interna de cada aplicativo altere visualmente peso, largura ou altura do rodapé;
- corpo de `12px`, entrelinha `1.2`, cor normal `#CBD5E4`;
- textos fortes em `#F8F5EC`, peso `600`;
- rótulo `DESENVOLVIDO` em `10.5px`, peso `700`, caixa-alta, tracking `.14em` e cor `#D3B56E`;
- marca do IFSC em `22 × 26px`;
- assinatura horizontal do INOVALAB em `66 × 26px`;
- dois divisores de `1 × 20px`, em `rgba(211,181,110,.7)`;
- sufixo da aplicação e `Class` final em Georgia/Times New Roman, itálico, peso `400`, cor coral `#D85C3C`;
- versão em itálico e cor `#CBD5E4`;
- link `GitHub ↗` em `#E1C986`, peso `400`, sem sublinhado no repouso.

No trecho editorial, o sufixo da aplicação e a palavra final `Class` devem usar Newsreader Italic em coral. Exemplos: `Class` + *Saga*; `Ecossistema Digital de Aprendizagem` + *Class*.

### 5.3 Fixação

O rodapé DEVE permanecer fixo na parte inferior nas aplicações do ecossistema. Nesse caso:

- o documento deve reservar espaço inferior igual ou maior que a altura do rodapé;
- modais, barras de ferramentas e botões flutuantes não podem ficar escondidos atrás dele;
- abaixo de `1240px`, a frase extensa do Ecossistema pode ser ocultada, preservando versão e GitHub;
- abaixo de `1000px`, o texto institucional e o primeiro divisor podem ser ocultados;
- abaixo de `700px`, a assinatura do INOVALAB e o segundo divisor podem ser ocultados, o intervalo passa a `8px`, o corpo a `11px` e o rótulo `DESENVOLVIDO` pode ser ocultado;
- a barra não deve aparecer na impressão.

### 5.4 Créditos

Os créditos são parte da identidade e da licença do Ecossistema Class. **Não devem ser removidos, ocultados, abreviados a ponto de perder significado, cobertos por outros elementos ou apresentados com contraste insuficiente.**

## 7. Ícones, favicon e marcas de aplicação

### 6.1 Favicon

Todos os favicons devem manter o padrão familiar:

- formato quadrado com cantos arredondados;
- fundo claro `#FFF8ED`;
- símbolo oficial centralizado;
- margem de segurança aproximada de 12% a 16%;
- raio de canto próximo de 22% do lado;
- legibilidade em `16px`, `32px` e `48px`.

Entregas mínimas:

- `favicon.svg`;
- `favicon.ico`;
- PNG de `16`, `32` e `48px`;
- `apple-touch-icon.png` de `180px`;
- ícones PWA de `192` e `512px`;
- versões `maskable` quando houver manifesto PWA.

Não usar o símbolo transparente isolado como favicon. O quadrado creme arredondado é parte do padrão.

### 6.2 Logotipos

- usar os arquivos oficiais desta coleção;
- preservar proporção, cores e área de respiro;
- não inclinar, esticar, contornar, sombrear ou recolorir;
- usar versão positiva em superfícies claras e negativa somente em superfícies escuras;
- em catálogos e cartões de ferramentas, preferir o logotipo horizontal completo, nunca uma letra improvisada.

## 8. Cartões de aplicações

Quando uma tela lista ferramentas do ecossistema:

- cada cartão deve exibir o ícone oficial e uma assinatura HTML legível, com os mesmos pesos do cabeçalho;
- nome, função e estado devem ser visualmente distintos;
- estados como `Disponível`, `Piloto` ou `Em preparação` devem unir texto e cor;
- todo cartão interativo precisa de foco visível e alvo de clique claro;
- a descrição deve ser objetiva e ocupar espaço equivalente entre cartões;
- não usar iniciais genéricas em lugar dos ícones oficiais;
- não reduzir o logotipo horizontal completo até tornar seu subtítulo ilegível;
- o subtítulo funcional deve ser texto HTML, nunca texto minúsculo preso dentro de uma imagem;
- todas as aplicações devem apresentar subtítulo, inclusive o ClassClavis.

## 9. Superfícies e densidade

- fundo geral de aplicações: `#F4F5F6`;
- cabeçalho, painéis e modais: branco;
- campos: `#FBFCFD`;
- painel lateral de navegação: `#F9FAFB`;
- bordas funcionais: `#DFE4EA`, normalmente `1px`;
- raios funcionais: `5px` a `8px`; raios maiores ficam reservados a cartões editoriais;
- sombras: discretas ou ausentes em áreas densas de trabalho;
- espaçamento interno de painéis: `20px` a `24px` em desktop;
- campos: altura mínima de `42px`;
- botões de trabalho: altura mínima de `40px`.

O padrão evita grandes fundos creme, sombras decorativas intensas e excesso de cartões arredondados em aplicações de trabalho. O resultado deve ser claro, técnico, leve e silencioso, como o ClassAuthor.

## 10. Acessibilidade

Toda aplicação deve:

- usar `header`, `nav`, `main` e `footer` semanticamente;
- apresentar alternativa textual em imagens funcionais;
- manter contraste mínimo WCAG AA;
- oferecer foco de teclado visível;
- não depender somente de cor para comunicar estado;
- respeitar `prefers-reduced-motion`;
- manter alvos de toque com pelo menos `44 × 44px` em interfaces móveis;
- permitir zoom sem perda de conteúdo ou controles.

## 11. Versionamento semântico

Todas as aplicações e este repositório usam `MAJOR.MINOR.PATCH`:

- **MAJOR:** mudança incompatível de arquitetura, integração ou contrato visual;
- **MINOR:** nova funcionalidade compatível, novo componente ou ampliação significativa do padrão;
- **PATCH:** correção compatível de estilo, conteúdo, acessibilidade ou defeito.

Em cada publicação, devem ser atualizados juntos:

1. arquivo ou constante de versão;
2. `CHANGELOG.md`;
3. versão visível no rodapé;
4. manifesto ou `package.json`, quando houver;
5. etiqueta Git `vX.Y.Z`.

Recursos sujeitos a cache, como favicon e folhas de estilo, podem receber consulta de versão (`?v=1.0.0`) sempre que necessário.

## 12. Organização dos recursos

```text
ecossistema/<aplicacao>/
  <aplicacao>-icone.svg
  <aplicacao>-logo-horizontal.svg
  <aplicacao>-simbolo.svg

padroes/interface/
  tokens.css
  class-shell.css
  exemplo-shell.html
```

Novos arquivos devem usar nomes minúsculos, sem espaços e com hífens. O código de cada aplicação deve consumir a cópia publicada ou incorporar uma versão identificada desses recursos, evitando links frágeis para arquivos sem versão.

## 13. Como aplicar

1. localizar a marca oficial da aplicação em `ecossistema/`;
2. importar `tokens.css` e `class-shell.css`, ou portar os mesmos tokens para o framework usado;
3. adaptar o HTML de `exemplo-shell.html` sem remover os créditos;
4. substituir nome, descrição, versão e ações específicas;
5. configurar favicon e manifesto;
6. testar desktop, tablet, smartphone, teclado e impressão;
7. executar o [checklist de conformidade](CHECKLIST-DE-CONFORMIDADE.md);
8. atualizar versão, histórico e etiqueta Git.

## 14. Governança

Alterações neste padrão devem ser deliberadas, registradas no `CHANGELOG.md` e publicadas com nova versão semântica. Aplicações não devem criar unilateralmente outro cabeçalho, rodapé ou tratamento de marca sem que a necessidade seja documentada e incorporada ao padrão central.
