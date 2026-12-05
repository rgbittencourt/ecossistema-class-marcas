# Marcas do Ecossistema Class

Ícones, logotipos, pranchas e pacotes de implementação de todas as ferramentas do **Ecossistema Digital de Aprendizagem Class**, desenvolvido no INOVALAB (IFSC Campus Florianópolis-Continente).

![As onze marcas do Ecossistema Class](ecossistema/ecossistema-familia.png)

Todas as marcas partem da mesma janela em arco azul-marinho sobre um quadrado creme, com uma única área acesa em coral. Cada ferramenta conta sua função dentro do arco.

| Ferramenta | Função | Situação |
|---|---|---|
| ClassAtrium | Portal de entrada | Em implantação |
| ClassClavis | Licenças, autorizações e acesso seguro | Em implantação |
| ClassAuthor | Geração de aulas | Em uso |
| ClassAtelier | Editor de aulas | Em uso |
| ClassAcervo | Repositório e publicação | Em uso |
| ClassNotlibro | Cadernos de anotações dos alunos | Em implantação |
| ClassTilpass | Adaptação de materiais, atividades e avaliações por barreira de aprendizagem | Em planejamento |
| ClassElenchos | Avaliações e rubricas | Projeto definido |
| ClassGradus | Controle de notas | Projeto definido |
| ClassSaga | Relatórios | Em implantação |
| ClassPuente | Integrações, Moodle e LTI | Em implantação |

## O que há aqui

| Pasta | Conteúdo |
|---|---|
| [`ecossistema/`](ecossistema/) | Para cada uma das onze ferramentas, ícone (SVG e PNG de 512, 192, 96 e 48 px), símbolo, logotipo horizontal e favicon (SVG, ICO e PNG de 16, 32 e 48 px). Também a assinatura "Ecossistema Class", a prancha da família e o catálogo [`ecossistema.json`](ecossistema/ecossistema.json), com nome, função, idioma, significado, situação e arquivos de cada ferramenta |
| [`ferramentas/classclavis/`](ferramentas/classclavis/) | Pacote completo de implementação do ClassClavis: favicon, ícones de app e PWA, manifesto, logos em todas as versões, tokens e manual (`LEIA-ME.md`) |
| [`ferramentas/classatrium/`](ferramentas/classatrium/) | Pacote completo de implementação do ClassAtrium, no mesmo formato |
| [`ferramentas/classtilpass/`](ferramentas/classtilpass/) | Pacote completo de implementação do ClassTilpass, no mesmo formato: favicon.ico, PNGs de 16, 32 e 48 px, apple-touch-icon de 180 px, ícones PWA comuns e maskable, manifesto, logotipos, tokens e manual |
| [`pranchas/`](pranchas/) | As pranchas de apresentação em PNG: [Marcas do Ecossistema Class](pranchas/marcas/marcas-do-ecossistema-class.png) e as quatro pranchas do ClassClavis, do ClassAtrium e do [ClassTilpass](pranchas/classtilpass/) (logotipo, versões, favicon e ícones, cores e tipografia). Em `pranchas/fonte/`, o código de cada prancha |
| [`cartoes/ecossistema-class/`](cartoes/ecossistema-class/) | Cartão NFC de acesso ao Ecossistema Class, modelos A e B: PDF pronto para a gráfica (com sangria), PNGs a 300 dpi e as [instruções para a gráfica](cartoes/ecossistema-class/LEIA-ME.md). Em `cartoes/fonte/`, o código de cada face |
| [`propostas/`](propostas/) | Propostas em avaliação, que não substituem as marcas oficiais. Hoje: [as sete opções de símbolo do ClassElenchos, com a B escolhida](propostas/classelenchos/) e [o percurso de escolha do símbolo do ClassTilpass](propostas/classtilpass/) |
| [`fonte/`](fonte/) | Os geradores que produzem todos os arquivos acima |

Documentos centrais:

- [`docs/MANUAL-COMPLETO-ECOSSISTEMA-CLASS.md`](docs/MANUAL-COMPLETO-ECOSSISTEMA-CLASS.md): percurso, versões e responsabilidades das ferramentas;
- [`docs/ESTRATEGIA-DE-DOMINIO-E-EMAIL.md`](docs/ESTRATEGIA-DE-DOMINIO-E-EMAIL.md): recomendação de nome, registrador, DNS, remetente e governança para um futuro domínio próprio.
- [`docs/POLITICA-DE-PRIVACIDADE-RETENCAO-E-RECUPERACAO.md`](docs/POLITICA-DE-PRIVACIDADE-RETENCAO-E-RECUPERACAO.md): inventário atual, prazos aprovados para homologação, expurgo manual restrito, backup, recuperação e decisões pendentes antes da produção.

Os pacotes `.zip` de implementação, prontos para enviar a quem vai aplicar a marca, estão na página de [Releases](../../releases).

## Padrão compartilhado de interface

O repositório também é a fonte oficial do padrão de interface usado em todas as aplicações:

- [`docs/PADRAO-DE-INTERFACE.md`](docs/PADRAO-DE-INTERFACE.md): norma completa para cabeçalho, rodapé, favicons, logotipos, cartões, acessibilidade, responsividade e versionamento;
- [`docs/CHECKLIST-DE-CONFORMIDADE.md`](docs/CHECKLIST-DE-CONFORMIDADE.md): lista de verificação antes de publicar;
- [`padroes/interface/`](padroes/interface/): tokens CSS, componentes-base e exemplo funcional reutilizável.

O cabeçalho toma o **ClassAuthor** como referência; a barra inferior toma o **ClassAtelier v1.38.2** como referência normativa. Os créditos ao IFSC, ao INOVALAB e aos desenvolvedores de cada aplicação são obrigatórios. Toda evolução deve seguir Versionamento Semântico.

## Cores e tipografia

| Cor | Valor | Papel |
|---|---|---|
| Azul-marinho | `#14213D` | O arco, a estrutura, "Class" |
| Coral | `#E76F51` | A única área acesa |
| Coral texto | `#BF4C34` | O nome da ferramenta, sobre fundo claro |
| Amarelo | `#F4B942` | Objetos e luz (caneta, marca-texto, chave, janela iluminada) |
| Creme | `#FFF8ED` | Quadrado do ícone e traços dentro do arco |
| Papel | `#FBF6EC` | Fundo das páginas |

O prefixo **Class** usa DM Sans ExtraBold (800, −0,04 em). O nome da ferramenta usa **Newsreader Italic** (400). Rótulos e subtítulos usam DM Mono em caixa-alta. As três fontes são do Google Fonts, com licença OFL. Em todos os SVGs de logotipo, o texto já está convertido em contornos.

## Como regenerar

Os scripts de `fonte/` rodam no Windows com Git Bash e PowerShell, e precisam do Microsoft Edge para gerar os PNGs. A conversão de texto em contornos usa Python com `fonttools` e `uharfbuzz` e os arquivos das fontes DM Sans, Newsreader Italic e DM Mono.

- `fonte/classclavis/` e `fonte/classatrium/`: `simbolo.sh` desenha o símbolo, `gerar.sh` produz os SVGs e `entrega.sh` monta o pacote. `contornos.py` converte texto em contornos e `ico.ps1` monta o `favicon.ico`.
- `fonte/classatrium/ecossistema.py`: gera as marcas das onze ferramentas e o catálogo.
- `fonte/classtilpass/pacote.py`: gera o pacote completo do ClassTilpass em `ferramentas/classtilpass/` (usa Playwright com Chromium no lugar do Edge).
- `fonte/favicons.py`: gera o `favicon.svg`, o `favicon.ico` (16, 32 e 48 px) e os PNGs de favicon de cada ferramenta em `ecossistema/<id>/` (Playwright com Chromium).
- `fonte/pranchas.py`: renderiza as pranchas de `pranchas/fonte/` como PNG.
- `fonte/cartoes.py`: gera as artes do cartão NFC do Ecossistema Class (PNG a 300 dpi e PDF para a gráfica) a partir de `cartoes/fonte/`.

Os scripts foram escritos para a estrutura de pastas em que foram criados. Para rodá-los a partir deste repositório, pode ser preciso ajustar os caminhos.
