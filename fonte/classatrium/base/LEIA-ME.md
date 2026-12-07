# ClassAtrium: manual de aplicação da marca

O ClassAtrium é o **portal de entrada do Ecossistema Digital de Aprendizagem Class**. Ele identifica o usuário e mostra só as ferramentas, aulas e recursos que o ClassClavis autorizou. Este pacote tem tudo o que é preciso para aplicar a marca do ClassAtrium e, na pasta `ecossistema/`, as marcas de **todas as ferramentas do Ecossistema Class**, que o portal exibe (veja a seção 7). Use os arquivos como estão: não redesenhe e não troque as cores.

## 1. O símbolo

O símbolo é a mesma janela em arco azul-marinho do ClassAtelier e do ClassAuthor, presente em todas as ferramentas Class. No ClassAtrium, ela está iluminada por dentro e de cortinas abertas:

- **As cortinas abertas:** amarradas nas laterais, elas deixam a luz amarela entrar. O vão entre as duas, estreito no alto e largo embaixo, forma com a travessa a letra **A**, de forma discreta.
- **Os três caminhos:** os três painéis abaixo da travessa levam às ferramentas, às aulas e aos recursos.
- **O ponto coral:** o usuário autenticado entrando pelo painel do meio.

A marca fala de acesso e descoberta, não de controle. Por isso não usa cadeado, chave nem escudo: esses elementos pertencem ao ClassClavis.

## 2. Ícones do navegador e do app (pasta `web/`)

Copie **todo o conteúdo de `web/`** para a raiz pública do projeto (`public/` em Vite, Next.js ou React, ou a raiz do GitHub Pages). Depois cole `web/head.html` dentro do `<head>`.

| Arquivo | Para quê |
|---|---|
| `favicon.ico` | Favicon clássico, com 16, 32 e 48 px no mesmo arquivo |
| `favicon.svg` | Favicon vetorial (versão reduzida, desenhada para 16 px) |
| `favicon-16.png`, `favicon-32.png`, `favicon-48.png` | Favicons soltos em PNG |
| `apple-touch-icon.png` | Ícone de 180 × 180 para a tela inicial do iPhone e do iPad |
| `icon-192.png`, `icon-512.png` | Ícones do PWA (`purpose: any`), com cantos arredondados e fundo transparente |
| `icon-maskable-192.png`, `icon-maskable-512.png` | Ícones do PWA para Android (`purpose: maskable`), com o símbolo dentro da zona segura |
| `site.webmanifest` | Manifesto do PWA |
| `og-image.png` | Imagem de compartilhamento (1200 × 630) |
| `head.html` | As tags do `<head>`. Troque `https://SEU-DOMINIO` pela URL pública |

- **Manifesto existente:** se o app já tiver um manifesto, junte os campos `name`, `theme_color`, `background_color` e `icons` em vez de substituir o arquivo inteiro.
- **App fora da raiz:** se o app não ficar na raiz do domínio (por exemplo, `usuario.github.io/classatrium/`), use caminhos relativos (`./arquivo`) no `head.html` e no manifesto, e troque `start_url` para `./`.

## 3. Logotipo na interface

Todos os SVGs já têm o texto **convertido em contornos** e funcionam sem fontes instaladas: em `<img>`, inline, em CSS e em editores gráficos. Ao usar como `<img>`, ponha `alt="ClassAtrium"`.

| Situação | Arquivo |
|---|---|
| Barra superior ou cabeçalho com fundo claro | `svg/classatrium-logo-horizontal.svg` |
| Barra superior com fundo azul-marinho | `svg/classatrium-logo-horizontal-negativo.svg` |
| Tela de entrada, login, boas-vindas | `svg/classatrium-logo-vertical.svg` (ou `-negativo`) |
| Menu recolhido, avatar do app, espaço pequeno | `svg/classatrium-simbolo.svg` |
| Impressão em uma cor, carimbo | `svg/classatrium-logo-horizontal-mono.svg`, `svg/classatrium-simbolo-mono.svg` |
| Onde SVG não for aceito (e-mail, documentos) | o PNG de mesmo nome em `png/` |

O logotipo tem três partes: o símbolo, o nome "ClassAtrium" e o subtítulo "PORTAL DO ECOSSISTEMA CLASS". Abaixo de 32 px de altura, use o logotipo sem o subtítulo ou só o símbolo.

**Logotipo em texto (opcional):** com `tokens/tokens.css` e as fontes carregadas, use

```html
<span class="ca-wordmark"><b>Class</b><i>Atrium</i></span>
<span class="ca-subtitulo">Portal do Ecossistema Class</span>
<!-- sobre fundo azul-marinho, envolva num elemento com class="negativo" -->
```

## 4. Cores e tipografia (pasta `tokens/`)

| Token | Valor | Papel |
|---|---|---|
| `--class-marinho` | `#14213D` | Estrutura o portal; textos principais; "Class" |
| `--class-coral` | `#E76F51` | O usuário ou o ponto ativo, e mais nada. Use com parcimônia na interface também |
| `--class-coral-texto` | `#BF4C34` | "Atrium" e links sobre fundo claro |
| `--class-amarelo` | `#F4B942` | A luz que entra pela janela. Nunca como cor de texto sobre fundo claro |
| `--class-creme` | `#FFF8ED` | Dobras e amarrações das cortinas; fundo do ícone; texto sobre o azul-marinho |
| `--class-papel` | `#FBF6EC` | Fundo das páginas |
| `--class-borda` | `#E5DCCB` | Bordas e divisórias |
| `--class-texto-2` | `#4A5263` | Texto secundário |

Fontes do Google Fonts (licença OFL):

- **DM Sans:** ExtraBold 800 com −0,04 em no "Class"; 400 e 500 na interface.
- **Newsreader Italic 400:** "Atrium" e destaques editoriais.
- **DM Mono 400:** subtítulo e rótulos, em caixa-alta com espaçamento de +0,24 em.

## 5. Regras de uso

- **Não altere o símbolo.** Não gire, não estique, não troque cores e não aplique sombra, gradiente ou 3D. Não acrescente elementos de segurança, como cadeado ou escudo.
- **Margem livre:** em volta do logotipo, no mínimo 1/4 da largura do símbolo. Em cabeçalhos, 16 px bastam.
- **Tamanhos:** o símbolo completo funciona de 512 até 32 px. Em 24 e 16 px, use o `favicon.svg`, que tira as dobras das cortinas e as divisões de baixo e reforça a travessa, as amarrações e o ponto.
- **Fundos:** a versão em cores vai sobre creme, papel ou branco, e a negativa sobre o azul-marinho. Sobre fotos ou cores fora da paleta, use a monocromática.
- **Coral:** é exclusivo do usuário ou do ponto ativo. Na interface, prefira coral para "você está aqui" e para o item selecionado, nunca para alertas.

## 6. Imagem de compartilhamento

`og-image.png` traz o símbolo, o nome, "Seu acesso ao Ecossistema Class" e "Ferramentas, aulas e recursos em um único lugar.", com o subtítulo do ecossistema no rodapé. O mesmo texto aparece em `og:title` e `og:description` no `head.html`.

## 7. As marcas de todo o ecossistema (pasta `ecossistema/`)

O ClassAtrium apresenta ao usuário as ferramentas que ele pode usar. Por isso o pacote traz as marcas das **onze ferramentas** do Ecossistema Class, todas no mesmo padrão: a janela em arco azul-marinho sobre o quadrado creme, com a função de cada uma desenhada dentro.

| Ordem | Ferramenta | Subtítulo na interface | Situação |
|---|---|---|---|
| 1 | ClassAtrium | Portal | Em implantação |
| 2 | ClassClavis | Licenças e acesso | Em implantação |
| 3 | ClassAuthor | Geração de aulas | Em uso |
| 4 | ClassAtelier | Editor de aulas | Em uso |
| 5 | ClassAcervo | Repositório e publicação | Em uso |
| 6 | ClassNotlibro | Cadernos de anotações | Em implantação |
| 7 | ClassTilpass | Adaptação | Em planejamento |
| 8 | ClassElenchos | Avaliações | Projeto definido |
| 9 | ClassGradus | Notas | Projeto definido |
| 10 | ClassSaga | Relatórios | Em implantação |
| 11 | ClassPuente | Integrações | Em implantação |

**Arquivos de cada ferramenta** (`ecossistema/<id>/`, por exemplo `ecossistema/classauthor/`):

| Arquivo | Para quê |
|---|---|
| `<id>-icone.svg` | Ícone quadrado creme com cantos arredondados: os cartões e o menu do portal |
| `<id>-icone-512.png`, `-192.png`, `-96.png`, `-48.png` | O mesmo ícone em PNG, com fundo transparente fora dos cantos |
| `<id>-simbolo.svg` | Só a janela, sem o quadrado, para pôr sobre outro fundo claro |
| `<id>-logo-horizontal.svg` / `.png` | Símbolo e nome, com o nome já em contornos |
| `<id>-favicon.svg`, `<id>-favicon.ico`, `<id>-favicon-16.png`, `-32.png`, `-48.png` | Favicon de cada ferramenta (o `.ico` traz 16, 32 e 48 px), para links e atalhos do portal |

**Catálogo `ecossistema/ecossistema.json`:** lista as onze ferramentas na ordem acima. Para cada uma traz `id`, `nome`, `subtitulo`, `funcao`, `idioma`, `significado`, `status` (`em-uso`, `em-implantacao`, `projeto-definido` ou `em-planejamento`), `statusRotulo` e os caminhos de todos os arquivos. Também traz as cores da família. O portal pode montar a tela de ferramentas lendo esse arquivo.

- **O que o portal mostra:** só as ferramentas que o ClassClavis autorizou para o usuário. O catálogo descreve todas, e quem decide o acesso é o ClassClavis.
- **Ferramentas ainda não disponíveis:** use `statusRotulo` como selo discreto no cartão ("Em implantação", "Projeto definido", "Em planejamento"), ou esconda essas ferramentas, conforme a regra de acesso.
- **Nomes difíceis de ler:** mostre sempre o `subtitulo` junto do nome, principalmente para ClassElenchos (Avaliações), ClassTilpass (Adaptação) e ClassSaga (Relatórios).

**Assinatura e prancha do ecossistema:**

- `ecossistema-class-assinatura.svg` / `.png` e a versão `-negativa`: a assinatura "Ecossistema *Class*", em DM Sans ExtraBold com "Class" em Newsreader Italic coral, como no canvas de marcas. O ecossistema não tem símbolo próprio. Quem o representa é a família de janelas.
- `ecossistema-familia.svg` / `.png` (1600 × 1000): as onze marcas lado a lado, com nome e subtítulo. Serve para página "sobre", apresentações e documentação.

O Uhuu! (quiz ao vivo) e o Interlúdio (atividades H5P) se integram ao ecossistema, mas são ferramentas próprias, fora da família Class. Por isso não estão neste pacote.
