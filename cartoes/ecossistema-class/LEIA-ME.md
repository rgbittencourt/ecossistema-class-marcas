# Cartão NFC de acesso ao Ecossistema Class

Cartão por aproximação (NFC) que dá acesso ao **Ecossistema Digital de Aprendizagem Class**, desenvolvido no INOVALAB (IFSC Câmpus Florianópolis-Continente). Há dois modelos, ambos com frente e verso:

| Modelo | Frente | Verso |
|---|---|---|
| **A**, azul-marinho Class | Assinatura "Ecossistema *Class*" e os ícones das onze ferramentas | Ícone do ClassAtrium, "Como usar" em três passos, logos do IFSC e do INOVALAB |
| **B**, grafite INOVALAB | "Ecossistema *Class*" com a colmeia de onze hexágonos, três nas cores do INOVALAB | As onze ferramentas com ícone, nome e função; logos do IFSC e do INOVALAB |

![Modelo A, frente](modelo-a-frente.png) ![Modelo A, verso](modelo-a-verso.png)

![Modelo B, frente](modelo-b-frente.png) ![Modelo B, verso](modelo-b-verso.png)

## Arquivos

| Arquivo | Para quê |
|---|---|
| `cartao-ecossistema-class-grafica.pdf` | **O arquivo para a gráfica.** 4 páginas, já com sangria: pág. 1 Modelo A frente · pág. 2 Modelo A verso · pág. 3 Modelo B frente · pág. 4 Modelo B verso |
| `modelo-*-sangria.png` | As mesmas faces com sangria, em PNG a 300 dpi (1059 × 684 px), caso a gráfica peça imagem |
| `modelo-*-frente.png`, `modelo-*-verso.png` | Faces no tamanho final, a 300 dpi (1013 × 638 px), para apresentações e prévias |

## Instruções para a gráfica

**Especificação**

- Formato: cartão padrão CR80 (cartão de crédito), **85,6 × 54 mm**, cantos arredondados (raio de cerca de 3 mm).
- Arquivo com **2 mm de sangria em cada lado**: cada página do PDF mede **89,6 × 58 mm**. Cortar 2 mm de cada borda.
- Margem de segurança: nenhum texto ou logo a menos de 3 mm da linha de corte.
- Material: PVC 0,76 mm, com chip NFC.
- Impressão: colorida frente e verso (4×4).
- Cores: o arquivo está em RGB. **Converter para CMYK** e enviar uma prova antes de imprimir. Atenção ao azul-marinho `#14213D` (modelo A), ao grafite `#1C1B19` (modelo B), ao coral `#E76F51` e ao caramelo `#D9A15E`.
- Os textos e ícones do PDF estão em vetor. O único elemento em bitmap é o logo do IFSC, em PNG de alta resolução (acima de 1000 dpi no tamanho impresso).

**Ordem das páginas**

1. Modelo A, frente
2. Modelo A, verso
3. Modelo B, frente
4. Modelo B, verso

Cada verso deve ficar de cabeça para cima em relação à sua frente (virar o cartão pela borda lateral).

**Mensagem pronta para enviar à gráfica**

> Segue o arquivo de cartões NFC em PVC (padrão cartão de crédito, 85,6 × 54 mm), frente e verso, já com 2 mm de sangria em cada lado.
> Páginas 1–2: Modelo A — [QTD] unidades
> Páginas 3–4: Modelo B — [QTD] unidades
> PVC 0,76 mm com chip NFC, cantos arredondados, impressão colorida frente e verso. Por favor, converter para CMYK e me mandar uma prova antes de imprimir.

**Antes de fechar o pedido, perguntar à gráfica**

- Os cartões NFC já existem (comprados à parte) ou a gráfica fornece? Se já existem, a gráfica imprime sobre eles? Isso exige impressora de cartão PVC. Se não imprimir, a alternativa é adesivo vinil no tamanho do cartão.
- A gráfica precisa de marcas de corte ou de outra sangria (3 mm, por exemplo)? Se sim, regenerar os arquivos ajustando `S` em `fonte/cartoes.py`.

## Como regenerar

Na raiz do repositório, com o Microsoft Edge instalado e internet (as fontes vêm do Google Fonts):

```
python -I fonte/cartoes.py
```

O script lê as artes em [`cartoes/fonte/`](../fonte/) (o código das artboards do canvas "Cartão NFC INOVALAB — Sistema de Reservas", páginas "Ecossistema Class") e grava todos os arquivos desta pasta. Ao mudar a arte no canvas, copie a artboard de novo para `cartoes/fonte/` antes de regenerar.

Tipografia: DM Sans, DM Mono e Newsreader Italic (Class); Montserrat para o nome INOVALAB. Cores do Class conforme o [README](../../README.md#cores-e-tipografia); cores do INOVALAB: grafite `#1C1B19`, `#34322E`, cinza `#8C8881` e caramelo `#D9A15E`.
