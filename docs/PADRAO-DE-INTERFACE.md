# Padrão de interface do Ecossistema Class

**Versão da norma:** 1.0.0  
**Responsável:** Prof. Rogério Bittencourt · INOVALAB — IFSC  
**Referências visuais:** cabeçalho do ClassAuthor e rodapé do ClassSaga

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
| `--class-borda` | `#E5DCCB` | bordas e divisórias |
| `--class-texto-2` | `#4A5263` | texto secundário |
| `--class-sucesso` | `#27866D` | estado disponível ou conectado |

Não se deve criar uma nova tonalidade “parecida” quando um token já resolve a função. Variações necessárias devem ser registradas como novos tokens, com finalidade explícita.

### 3.2 Tipografia

- **DM Sans:** interface, botões, textos funcionais e a palavra `Class`.
- **Newsreader:** títulos editoriais e o sufixo da ferramenta em itálico, como *Saga*, *Atrium* ou *Author*.
- **DM Mono:** rótulos curtos, subtítulos da marca, metadados e identificadores.

No logotipo tipográfico, `Class` usa DM Sans ExtraBold; o nome da aplicação usa Newsreader Italic e coral. Não se deve reproduzir o nome completo com uma única fonte ou um único peso.

## 4. Cabeçalho compartilhado

O cabeçalho de referência é o do **ClassAuthor**.

### 4.1 Estrutura obrigatória

1. superfície branca;
2. marca horizontal oficial da aplicação, à esquerda;
3. ações específicas da aplicação, à direita;
4. estado da sessão ou do serviço no extremo direito, quando aplicável;
5. filete inferior dourado de `1px`;
6. altura compacta e consistente, entre `68px` e `76px` em desktop.

O cabeçalho PODE ser fixo ou aderente ao topo. Se for fixo, o conteúdo deve receber compensação de altura e nunca ficar encoberto.

### 4.2 Marca no cabeçalho

- usar o arquivo `ecossistema/<aplicacao>/<aplicacao>-logo-horizontal.svg`;
- altura visual recomendada entre `42px` e `54px`;
- preservar proporção com `width: auto` e `object-fit: contain`;
- oferecer texto alternativo com o nome e a função da aplicação;
- nunca usar versão negativa sobre fundo branco;
- nunca ampliar um PNG pequeno quando existir SVG.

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

## 5. Rodapé compartilhado

O rodapé de referência é o do **ClassSaga**, derivado do padrão institucional usado no ClassAuthor.

### 5.1 Estrutura obrigatória

O rodapé deve apresentar, nesta ordem lógica:

1. identificação do **Instituto Federal de Santa Catarina · Câmpus Florianópolis-Continente**;
2. separador vertical;
3. `DESENVOLVIDO PELO Prof. Rogério Bittencourt`;
4. identificação do **INOVALAB**;
5. separador vertical;
6. `O ClassNome integra o Ecossistema Digital de Aprendizagem Class · vX.Y.Z`;
7. link `GitHub ↗`, apontando para `https://github.com/rgbittencourt`.

### 5.2 Aparência

- fundo azul-marinho `--class-rodape`;
- filete superior dourado de `1px`;
- textos brancos, creme ou azul muito claro;
- corpo compacto, porém legível, normalmente entre `11px` e `12px`;
- conteúdo centralizado em largura máxima comum às páginas;
- separadores discretos, sem poluição visual.

No trecho editorial, o sufixo da aplicação e a palavra final `Class` devem usar Newsreader Italic em coral. Exemplos: `Class` + *Saga*; `Ecossistema Digital de Aprendizagem` + *Class*.

### 5.3 Fixação

O rodapé PODE permanecer fixo na parte inferior quando isso favorecer uma aplicação de trabalho contínuo. Nesse caso:

- o documento deve reservar espaço inferior igual ou maior que a altura do rodapé;
- modais, barras de ferramentas e botões flutuantes não podem ficar escondidos atrás dele;
- em telas pequenas, o rodapé pode se tornar estático ou crescer em altura para manter a leitura.

### 5.4 Créditos

Os créditos são parte da identidade e da licença do Ecossistema Class. **Não devem ser removidos, ocultados, abreviados a ponto de perder significado, cobertos por outros elementos ou apresentados com contraste insuficiente.**

## 6. Ícones, favicon e marcas de aplicação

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

## 7. Cartões de aplicações

Quando uma tela lista ferramentas do ecossistema:

- cada cartão deve exibir a marca oficial da aplicação;
- nome, função e estado devem ser visualmente distintos;
- estados como `Disponível`, `Piloto` ou `Em preparação` devem unir texto e cor;
- todo cartão interativo precisa de foco visível e alvo de clique claro;
- a descrição deve ser objetiva e ocupar espaço equivalente entre cartões;
- não usar iniciais genéricas em lugar dos ícones oficiais.

## 8. Acessibilidade

Toda aplicação deve:

- usar `header`, `nav`, `main` e `footer` semanticamente;
- apresentar alternativa textual em imagens funcionais;
- manter contraste mínimo WCAG AA;
- oferecer foco de teclado visível;
- não depender somente de cor para comunicar estado;
- respeitar `prefers-reduced-motion`;
- manter alvos de toque com pelo menos `44 × 44px` em interfaces móveis;
- permitir zoom sem perda de conteúdo ou controles.

## 9. Versionamento semântico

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

## 10. Organização dos recursos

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

## 11. Como aplicar

1. localizar a marca oficial da aplicação em `ecossistema/`;
2. importar `tokens.css` e `class-shell.css`, ou portar os mesmos tokens para o framework usado;
3. adaptar o HTML de `exemplo-shell.html` sem remover os créditos;
4. substituir nome, descrição, versão e ações específicas;
5. configurar favicon e manifesto;
6. testar desktop, tablet, smartphone, teclado e impressão;
7. executar o [checklist de conformidade](CHECKLIST-DE-CONFORMIDADE.md);
8. atualizar versão, histórico e etiqueta Git.

## 12. Governança

Alterações neste padrão devem ser deliberadas, registradas no `CHANGELOG.md` e publicadas com nova versão semântica. Aplicações não devem criar unilateralmente outro cabeçalho, rodapé ou tratamento de marca sem que a necessidade seja documentada e incorporada ao padrão central.
