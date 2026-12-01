# Gera os SVGs e as pranchas do canvas. Rodar a partir de classclavis/:  bash fonte/gerar.sh
source fonte/simbolo.sh
MONONEG="$K $N $K $N $K $K $N"
SANS="'DM Sans', Inter, Arial, sans-serif"; SERIF="Newsreader, Georgia, 'Times New Roman', serif"
wsvg(){ echo "<text x=\"$1\" y=\"$2\" text-anchor=\"$3\" font-size=\"$4\"><tspan font-family=\"$SANS\" font-weight=\"800\" letter-spacing=\"-0.04em\" fill=\"$5\">Class</tspan><tspan font-family=\"$SERIF\" font-style=\"italic\" font-weight=\"400\" fill=\"$6\">Clavis</tspan></text>"; }
open(){ echo "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"$1\" role=\"img\" aria-label=\"ClassClavis\">"; }
nest(){ local x=$1 y=$2 s=$3; shift 3; echo "<svg x=\"$x\" y=\"$y\" width=\"$s\" height=\"$s\" viewBox=\"8 10 80 80\">$(sym "$@")</svg>"; }
app(){ echo "<rect x=\"4\" y=\"4\" width=\"120\" height=\"120\" rx=\"28\" fill=\"$K\"></rect><g transform=\"translate(17.07 17.07) scale(1.0667)\">$(sym $COR)</g>"; }

{ open "8 10 80 80"; sym $COR; echo "</svg>"; } > classclavis-simbolo.svg
{ open "8 10 80 80"; sym $MONO; echo "</svg>"; } > classclavis-simbolo-mono.svg
{ open "8 10 80 80"; echo "<rect x=\"8\" y=\"10\" width=\"80\" height=\"80\" fill=\"$N\"></rect>"; sym $NEG; echo "</svg>"; } > classclavis-simbolo-negativo.svg
{ open "8 10 80 80"; mini $N $Y $C; echo "</svg>"; } > favicon.svg
{ open "0 0 128 128"; app; echo "</svg>"; } > classclavis-icone-app.svg
{ open "0 0 452 128"; nest 0 8 112 $COR; wsvg 116 86 start 64 $N $T; echo "</svg>"; } > classclavis-logo-horizontal.svg
{ open "0 0 452 128"; nest 0 8 112 $MONO; wsvg 116 86 start 64 $N $N; echo "</svg>"; } > classclavis-logo-horizontal-mono.svg
{ open "0 0 480 168"; echo "<rect width=\"480\" height=\"168\" fill=\"$N\"></rect>"; nest 20 28 112 $NEG; wsvg 136 106 start 64 $K $C; echo "</svg>"; } > classclavis-logo-horizontal-negativo.svg
{ open "0 0 400 260"; nest 128 0 144 $COR; wsvg 200 228 middle 60 $N $T; echo "</svg>"; } > classclavis-logo-vertical.svg
{ open "0 0 440 300"; echo "<rect width=\"440\" height=\"300\" fill=\"$N\"></rect>"; nest 148 20 144 $NEG; wsvg 220 248 middle 60 $K $C; echo "</svg>"; } > classclavis-logo-vertical-negativo.svg
sed 's|role="img" aria-label="ClassClavis">|role="img" aria-labelledby="title desc"><title>Marca do ClassClavis</title><desc>Janela em arco com o vidro em quatro partes e um painel aceso; por cima, a chave com a argola em C, o núcleo coral e três dentes.</desc>|' classclavis-icone-app.svg > marcas/classclavis-marca.svg

# ---------- pranchas
P=canvas/project
mk(){ local s=$1 l=$2; shift 2; echo "<svg width=\"$s\" height=\"$s\" viewBox=\"8 10 80 80\" role=\"img\" aria-label=\"$l\">$(sym "$@")</svg>"; }
mkmini(){ echo "<svg width=\"$1\" height=\"$1\" viewBox=\"8 10 80 80\" role=\"img\" aria-label=\"Favicon $1 px\">$(mini $2 $3 $4)</svg>"; }
appi(){ echo "<svg width=\"$1\" height=\"$1\" viewBox=\"0 0 128 128\" role=\"img\" aria-label=\"Ícone de app $1 px\">$(app)</svg>"; }
fam(){ echo "<figure style=\"margin: 0; display: flex; flex-direction: column; align-items: center; gap: 10px\"><svg width=\"88\" height=\"88\" viewBox=\"0 0 128 128\" role=\"img\" aria-label=\"Marca do $2\"><rect x=\"4\" y=\"4\" width=\"120\" height=\"120\" rx=\"28\" fill=\"$K\"></rect><g transform=\"translate(17.07 17.07) scale(1.0667)\">$1</g></svg><figcaption style=\"font-size: 15px; font-weight: $3; color: $N\">$2</figcaption></figure>"; }
word(){ echo "<p style=\"margin: 0; font-size: $1px; line-height: 1\"><span style=\"font-family: 'DM Sans', sans-serif; font-weight: 800; letter-spacing: -0.04em; color: $2\">Class</span><span style=\"font-family: Newsreader, Georgia, serif; font-style: italic; font-weight: 400; color: $3\">Clavis</span></p>"; }
head(){ cat <<H
<!doctype html>
<html lang="pt-BR">
<head>
<meta charset="utf-8">
<title>$1</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=DM+Mono&amp;family=DM+Sans:wght@400;500;800&amp;family=Newsreader:ital,wght@1,400&amp;display=swap" rel="stylesheet">
<style>
body{margin:0}
a{color:#BF4C34}a:hover{color:#14213D}
</style>
</helmet>
H
}
foot(){ printf '%s\n' '</x-dc>' "<script type=\"text/x-dc\" data-dc-script data-props='{\"\$preview\":{\"width\":1440,\"height\":$1}}'>" 'class Component extends DCLogic {' 'renderVals() {' 'return {};' '}' '}' '</script>' '</body>' '</html>'; }
EYE="margin: 0; font-family: 'DM Mono', monospace; font-size: 13px; letter-spacing: 0.2em; color: #5a6475"
ROOT="box-sizing: border-box; background: #fbf6ec; font-family: 'DM Sans', sans-serif; color: $N; padding: 64px 88px; display: flex; flex-direction: column"
CAP="font-family: 'DM Mono', monospace; font-size: 12px; letter-spacing: 0.12em; text-transform: uppercase; color: #4a5263"
TILE="flex-grow: 1; border-radius: 20px; display: flex; align-items: center; justify-content: center"
H2="margin: 0; font-size: 32px; font-weight: 800; letter-spacing: -0.03em"
BODY="font-size: 15px; line-height: 1.5; color: #2a3346"

AUTHOR='<path d="M16 88V44A32 32 0 0 1 80 44V88Z" fill="#14213D"></path><path d="M48 12V88M16 52H80" stroke="#fff8ed" stroke-width="3"></path><path d="M48 52H80V88H48Z" fill="#e76f51"></path><g transform="translate(52 44) rotate(35) scale(0.78)"><g fill="#fff8ed" stroke="#fff8ed" stroke-width="7" stroke-linejoin="round"><rect x="-7" y="-44" width="14" height="58" rx="5"></rect><path d="M-6.5 14H6.5L4.5 23H-4.5Z"></path><path d="M-4.5 22C-10 30 -8 38 0 48C8 38 10 30 4.5 22Z"></path></g><g stroke="#14213d" stroke-width="1.8" stroke-linejoin="round"><rect x="-7" y="-44" width="14" height="58" rx="5" fill="#f4b942"></rect><rect x="-7" y="-31" width="14" height="5" fill="#e76f51"></rect><path d="M-6.5 14H6.5L4.5 23H-4.5Z" fill="#14213d"></path><path d="M-4.5 22C-10 30 -8 38 0 48C8 38 10 30 4.5 22Z" fill="#fff8ed"></path></g><path d="M0 33.5V47" stroke="#14213d" stroke-width="2" stroke-linecap="round"></path><circle cx="0" cy="31" r="2.4" fill="#14213d"></circle></g>'
ATELIER='<path d="M16 88V44A32 32 0 0 1 80 44V88Z" fill="#14213D"></path><path d="M48 12V88M16 52H80" stroke="#fff8ed" stroke-width="4"></path><path d="M48 52H80V88H48Z" fill="#e76f51"></path>'
ACERVO='<path d="M16 88V44A32 32 0 0 1 80 44V88Z" fill="#14213D"></path><path d="M16 50H80M16 69H80" stroke="#fff8ed" stroke-width="4"></path><path d="M16 50H80V69H16Z" fill="#e76f51"></path><path d="M40 59.5H56" stroke="#fff8ed" stroke-width="4" stroke-linecap="round"></path><path d="M42 36H54M42 79H54" stroke="#fff8ed" stroke-width="4" stroke-linecap="round"></path>'
GRADUS='<path d="M16 88V44A32 32 0 0 1 80 44V88Z" fill="#14213D"></path><path d="M58 50H80V88H58Z" fill="#e76f51"></path><path d="M16 74H37V62H58V50H80" fill="none" stroke="#fff8ed" stroke-width="4" stroke-linejoin="round"></path><path d="M37 74V88M58 62V88" stroke="#fff8ed" stroke-width="4"></path>'

{ head "ClassClavis — logotipo principal"; cat <<M
<div style="width: 1440px; height: 900px; $ROOT; gap: 40px">
<div style="display: flex; justify-content: space-between; align-items: baseline"><p style="$EYE">ECOSSISTEMA DIGITAL DE APRENDIZAGEM CLASS</p><p style="$EYE">LICENÇAS · AUTORIZAÇÕES · ACESSO SEGURO</p></div>
<div style="flex-grow: 1; display: flex; align-items: center; justify-content: center; gap: 36px">$(mk 230 "Símbolo ClassClavis" $COR)$(word 136 $N $T)</div>
<div style="display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 40px; font-size: 16px; line-height: 1.5; color: #2a3346">
<p style="margin: 0"><strong style="color: $N">A janela do ateliê.</strong> O mesmo arco com o vidro em quatro partes e o painel aceso do ClassAuthor e do ClassAtelier.</p>
<p style="margin: 0"><strong style="color: $T">A chave por cima.</strong> No lugar da caneta, uma chave amarela: a argola desenha o C e o núcleo coral é a autorização válida.</p>
<p style="margin: 0"><strong style="color: $N">Três dentes.</strong> Identidade, licença e permissão. A ponta da chave entra no painel aceso: é ali que o acesso se abre.</p>
</div>
<div style="display: flex; align-items: center; gap: 40px; padding-top: 28px; border-top: 1px solid #e5dccb">
<p style="$EYE; width: 150px">NA FAMÍLIA</p>
$(fam "$AUTHOR" ClassAuthor 500)$(fam "$ATELIER" ClassAtelier 500)$(fam "$ACERVO" ClassAcervo 500)$(fam "$GRADUS" ClassGradus 500)$(fam "$(sym $COR)" ClassClavis 800)
</div>
</div>
M
foot 900; } > $P/Main.dc.html

fig(){ echo "<figure style=\"margin: 0; display: flex; flex-direction: column; gap: 12px\"><div style=\"$TILE; $1\">$2</div><figcaption style=\"$CAP\">$3</figcaption></figure>"; }
{ head "ClassClavis — versões"; cat <<V
<div style="width: 1440px; height: 900px; $ROOT; gap: 28px">
<h1 style="$H2">Versões do logotipo</h1>
<div style="flex-grow: 1; display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); grid-template-rows: repeat(2, minmax(0, 1fr)); gap: 24px">
$(fig "background: #ffffff; border: 1px solid #e5dccb; flex-direction: column; gap: 10px" "$(mk 124 'Símbolo' $COR)$(word 46 $N $T)" "Vertical · cores")
$(fig "background: #ffffff; border: 1px solid #e5dccb; gap: 14px" "$(mk 88 'Símbolo monocromático' $MONO)$(word 46 $N $N)" "Horizontal · monocromática")
$(fig "background: $N; gap: 14px" "$(mk 88 'Símbolo negativo' $NEG)$(word 46 $K $C)" "Horizontal · negativa")
$(fig "background: $N; flex-direction: column; gap: 10px" "$(mk 124 'Símbolo negativo' $NEG)$(word 46 $K $C)" "Vertical · negativa")
$(fig "background: #fbf6ec; border: 1px solid #e5dccb" "$(mk 200 'Símbolo' $COR)" "Somente símbolo · cores")
<figure style="margin: 0; display: flex; flex-direction: column; gap: 12px"><div style="flex-grow: 1; display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 12px"><div style="$TILE; background: #ffffff; border: 1px solid #e5dccb">$(mk 140 'Símbolo em uma cor' $MONO)</div><div style="$TILE; background: $N">$(mk 140 'Símbolo em uma cor, negativo' $MONONEG)</div></div><figcaption style="$CAP">Símbolo · uma cor, positivo e negativo</figcaption></figure>
</div>
</div>
V
foot 900; } > $P/Versoes.dc.html

{ head "ClassClavis — favicon e ícone de app"; cat <<F
<div style="width: 1440px; height: 720px; $ROOT; flex-direction: row; gap: 72px">
<section style="flex: 1 1 0; display: flex; flex-direction: column; gap: 24px">
<h2 style="$H2">Favicon · versão reduzida</h2>
<div style="display: flex; gap: 36px; align-items: flex-start">
<svg width="300" height="300" viewBox="8 10 80 80" role="img" aria-label="Favicon ampliado sobre grade de 16 por 16" style="background: #ffffff; border: 1px solid #e5dccb"><defs><pattern id="px" x="8" y="10" width="5" height="5" patternUnits="userSpaceOnUse"><path d="M5 0V5H0" fill="none" stroke="#F4B942" stroke-width="0.2"></path></pattern></defs>$(mini $N $Y $C)<rect x="8" y="10" width="80" height="80" fill="url(#px)"></rect></svg>
<div style="display: flex; flex-direction: column; gap: 18px; max-width: 250px; $BODY">
<p style="margin: 0">Abaixo de 32 px a janela dividida e o contorno da chave viram ruído. O favicon guarda só o arco e a chave em pé, com traço de 2 px e núcleo de 2 px a 16 px.</p>
<div style="display: flex; align-items: flex-end; gap: 18px">$(mkmini 16 $N $Y $C)$(mkmini 24 $N $Y $C)$(mkmini 32 $N $Y $C)$(mkmini 48 $N $Y $C)</div>
<p style="margin: 0; $CAP">16 · 24 · 32 · 48 px reais</p>
</div>
</div>
<div style="display: flex; gap: 16px">
<div style="display: flex; align-items: center; gap: 10px; background: #ffffff; border: 1px solid #e5dccb; border-radius: 10px 10px 0 0; padding: 10px 16px; width: 230px">$(mkmini 16 $N $Y $C)<span style="font-size: 13px; color: $N">ClassClavis · Licenças</span></div>
<div style="display: flex; align-items: center; gap: 10px; background: #1e2433; border-radius: 10px 10px 0 0; padding: 10px 16px; width: 230px">$(mkmini 16 $K $N $C)<span style="font-size: 13px; color: $K">ClassClavis · Licenças</span></div>
</div>
</section>
<section style="flex: 1 1 0; display: flex; flex-direction: column; gap: 24px">
<h2 style="$H2">Ícone de app</h2>
<div style="flex-grow: 1; display: flex; align-items: flex-end; gap: 28px; padding: 20px; border-radius: 20px; background: #e9e1d2">$(appi 240)$(appi 120)$(appi 64)</div>
<p style="margin: 0; $BODY; max-width: 540px">O quadrado creme, a janela e a posição do objeto são os mesmos do ClassAuthor: lado a lado na tela inicial, a caneta e a chave conversam.</p>
</section>
</div>
F
foot 720; } > $P/Favicon.dc.html

# ---------- composições extras para a entrega (ícones de sistema)
full(){ # fundo creme inteiro, composição da família (apple-touch-icon)
  echo "<rect width=\"128\" height=\"128\" fill=\"$K\"></rect><g transform=\"translate(17.07 17.07) scale(1.0667)\">$(sym $COR)</g>"; }
mask(){ # PWA maskable: símbolo dentro da zona segura (círculo de 40%)
  echo "<rect width=\"128\" height=\"128\" fill=\"$K\"></rect><g transform=\"translate(18.4 16.5) scale(0.95)\">$(sym $COR)</g>"; }
{ open "0 0 128 128"; full; echo "</svg>"; } > entrega/svg/classclavis-apple-touch.svg
{ open "0 0 128 128"; mask; echo "</svg>"; } > entrega/svg/classclavis-icone-maskable.svg
# imagem de compartilhamento (1200 × 630), com texto (converter com contornos.py)
{ echo '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 630" role="img" aria-label="ClassClavis — licenças, autorizações e acesso seguro">'
  echo "<rect width=\"1200\" height=\"630\" fill=\"#FBF6EC\"></rect><svg x=\"150\" y=\"175\" width=\"220\" height=\"220\" viewBox=\"8 10 80 80\">$(sym $COR)</svg>"
  wsvg 392 330 start 128 $N $T
  echo "<text x=\"398\" y=\"392\" font-family=\"'DM Sans', Arial, sans-serif\" font-size=\"30\" fill=\"#4A5263\">Licenças, autorizações e acesso seguro</text>"
  echo "<text x=\"150\" y=\"560\" font-family=\"'DM Mono', 'Courier New', monospace\" font-size=\"20\" letter-spacing=\"4\" fill=\"#5A6475\">ECOSSISTEMA DIGITAL DE APRENDIZAGEM CLASS</text></svg>"
} > classclavis-og.svg
