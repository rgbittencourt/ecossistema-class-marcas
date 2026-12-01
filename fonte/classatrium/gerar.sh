# Gera os SVGs (com texto) e as pranchas do canvas. Rodar a partir de classatrium/:  bash fonte/gerar.sh
source fonte/simbolo.sh
SANS="'DM Sans', Inter, Arial, sans-serif"; SERIF="Newsreader, Georgia, 'Times New Roman', serif"; MONOF="'DM Mono', 'Courier New', monospace"
SUB="PORTAL DO ECOSSISTEMA CLASS"
wsvg(){ echo "<text x=\"$1\" y=\"$2\" text-anchor=\"$3\" font-size=\"$4\"><tspan font-family=\"$SANS\" font-weight=\"800\" letter-spacing=\"-0.04em\" fill=\"$5\">Class</tspan><tspan font-family=\"$SERIF\" font-style=\"italic\" font-weight=\"400\" fill=\"$6\">Atrium</tspan></text>"; }
ssvg(){ echo "<text x=\"$1\" y=\"$2\" text-anchor=\"$3\" font-family=\"$MONOF\" font-size=\"$4\" letter-spacing=\"$5\" fill=\"$6\">$SUB</text>"; }
open(){ echo "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"$1\" role=\"img\" aria-label=\"ClassAtrium — portal do Ecossistema Class\">"; }
nest(){ local x=$1 y=$2 s=$3; shift 3; echo "<svg x=\"$x\" y=\"$y\" width=\"$s\" height=\"$s\" viewBox=\"8 10 80 80\">$(sym "$@")</svg>"; }
app(){ echo "<rect x=\"4\" y=\"4\" width=\"120\" height=\"120\" rx=\"28\" fill=\"$K\"></rect><g transform=\"translate(17.07 17.07) scale(1.0667)\">$(sym $COR)</g>"; }

{ open "8 10 80 80"; sym $COR; echo "</svg>"; } > classatrium-simbolo.svg
{ open "8 10 80 80"; sym $MONO; echo "</svg>"; } > classatrium-simbolo-mono.svg
{ open "8 10 80 80"; echo "<rect x=\"8\" y=\"10\" width=\"80\" height=\"80\" fill=\"$N\"></rect>"; sym $NEG; echo "</svg>"; } > classatrium-simbolo-negativo.svg
{ open "8 10 80 80"; mini $COR; echo "</svg>"; } > favicon.svg
{ open "0 0 128 128"; app; echo "</svg>"; } > classatrium-icone-app.svg
{ open "0 0 128 128"; echo "<rect width=\"128\" height=\"128\" fill=\"$K\"></rect><g transform=\"translate(17.07 17.07) scale(1.0667)\">$(sym $COR)</g></svg>"; } > classatrium-apple-touch.svg
{ open "0 0 128 128"; echo "<rect width=\"128\" height=\"128\" fill=\"$K\"></rect><g transform=\"translate(18.4 16.5) scale(0.95)\">$(sym $COR)</g></svg>"; } > classatrium-icone-maskable.svg
# horizontais (nome + subtítulo à direita do símbolo)
{ open "0 0 470 128"; nest 0 8 112 $COR; wsvg 116 78 start 60 $N $T; ssvg 119 106 start 13.5 3.2 $N; echo "</svg>"; } > classatrium-logo-horizontal.svg
{ open "0 0 470 128"; nest 0 8 112 $MONO; wsvg 116 78 start 60 $N $N; ssvg 119 106 start 13.5 3.2 $N; echo "</svg>"; } > classatrium-logo-horizontal-mono.svg
{ open "0 0 510 168"; echo "<rect width=\"510\" height=\"168\" fill=\"$N\"></rect>"; nest 20 28 112 $NEG; wsvg 136 98 start 60 $K $C; ssvg 139 126 start 13.5 3.2 $K; echo "</svg>"; } > classatrium-logo-horizontal-negativo.svg
# verticais
{ open "0 0 400 300"; nest 128 0 144 $COR; wsvg 200 226 middle 56 $N $T; ssvg 200 262 middle 14 3.4 $N; echo "</svg>"; } > classatrium-logo-vertical.svg
{ open "0 0 440 340"; echo "<rect width=\"440\" height=\"340\" fill=\"$N\"></rect>"; nest 148 20 144 $NEG; wsvg 220 246 middle 56 $K $C; ssvg 220 282 middle 14 3.4 $K; echo "</svg>"; } > classatrium-logo-vertical-negativo.svg
# imagem de compartilhamento 1200 × 630
{ echo '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 630" role="img" aria-label="ClassAtrium — seu acesso ao Ecossistema Class">'
  echo "<rect width=\"1200\" height=\"630\" fill=\"#FBF6EC\"></rect>"; nest 120 150 260 $COR
  wsvg 410 300 start 120 $N $T
  echo "<text x=\"416\" y=\"366\" font-family=\"$SANS\" font-weight=\"500\" font-size=\"38\" fill=\"#14213D\">Seu acesso ao Ecossistema Class</text>"
  echo "<text x=\"416\" y=\"414\" font-family=\"$SANS\" font-size=\"28\" fill=\"#4A5263\">Ferramentas, aulas e recursos em um único lugar.</text>"
  ssvg 120 548 start 20 5 "#5A6475"; echo "</svg>"; } > classatrium-og.svg

# ---------- pranchas
P=canvas/project
mk(){ local s=$1 l=$2; shift 2; echo "<svg width=\"$s\" height=\"$s\" viewBox=\"8 10 80 80\" role=\"img\" aria-label=\"$l\">$(sym "$@")</svg>"; }
mkmini(){ local s=$1; shift; echo "<svg width=\"$s\" height=\"$s\" viewBox=\"8 10 80 80\" role=\"img\" aria-label=\"Favicon $s px\">$(mini "$@")</svg>"; }
appi(){ echo "<svg width=\"$1\" height=\"$1\" viewBox=\"0 0 128 128\" role=\"img\" aria-label=\"Ícone de app $1 px\">$(app)</svg>"; }
fam(){ echo "<figure style=\"margin: 0; display: flex; flex-direction: column; align-items: center; gap: 10px\"><svg width=\"84\" height=\"84\" viewBox=\"0 0 128 128\" role=\"img\" aria-label=\"Marca do $2\"><rect x=\"4\" y=\"4\" width=\"120\" height=\"120\" rx=\"28\" fill=\"$K\"></rect><g transform=\"translate(17.07 17.07) scale(1.0667)\">$1</g></svg><figcaption style=\"font-size: 15px; font-weight: $3; color: $N\">$2</figcaption></figure>"; }
word(){ echo "<p style=\"margin: 0; font-size: $1px; line-height: 1\"><span style=\"font-family: 'DM Sans', sans-serif; font-weight: 800; letter-spacing: -0.04em; color: $2\">Class</span><span style=\"font-family: Newsreader, Georgia, serif; font-style: italic; font-weight: 400; color: $3\">Atrium</span></p>"; }
sub(){ echo "<p style=\"margin: 0; font-family: 'DM Mono', monospace; font-size: $1px; letter-spacing: 0.24em; color: $2\">$SUB</p>"; }
lock(){ # horizontal: tam-simbolo tam-nome  6 cores do símbolo  corClass corAtrium corSub
  local s=$1 w=$2; shift 2; local a=$1 b=$2 c=$3 d=$4 e=$5 z=$6 f=$7 g=$8 h=$9
  echo "<div style=\"display: flex; align-items: center; gap: $((s/6))px\">$(mk $s 'Símbolo ClassAtrium' $a $b $c $d $e $z)<div style=\"display: flex; flex-direction: column; gap: $((w/5))px\">$(word $w $f $g)$(sub $((w/5+2)) $h)</div></div>"; }
vlock(){ local s=$1 w=$2; shift 2; local a=$1 b=$2 c=$3 d=$4 e=$5 z=$6 f=$7 g=$8 h=$9
  echo "<div style=\"display: flex; flex-direction: column; align-items: center; gap: 14px\">$(mk $s 'Símbolo ClassAtrium' $a $b $c $d $e $z)$(word $w $f $g)$(sub $((w/4)) $h)</div>"; }
head(){ printf '%s\n' '<!doctype html>' '<html lang="pt-BR">' '<head>' '<meta charset="utf-8">' "<title>$1</title>" '<script src="./support.js"></script>' '</head>' '<body>' '<x-dc>' '<helmet>' '<link rel="preconnect" href="https://fonts.googleapis.com">' '<link href="https://fonts.googleapis.com/css2?family=DM+Mono&amp;family=DM+Sans:wght@400;500;800&amp;family=Newsreader:ital,wght@1,400&amp;display=swap" rel="stylesheet">' '<style>' 'body{margin:0}' 'a{color:#BF4C34}a:hover{color:#14213D}' '</style>' '</helmet>'; }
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
PUENTE='<path d="M20 50A28 28 0 0 1 76 50" fill="none" stroke="#14213D" stroke-width="6" stroke-linecap="round"></path><path d="M34 29.5V50" stroke="#14213D" stroke-width="3"></path><path d="M48 22V50" stroke="#14213D" stroke-width="3"></path><path d="M62 29.5V50" stroke="#14213D" stroke-width="3"></path><path d="M10 58H86V88H72V80A24 24 0 0 0 24 80V88H10Z" fill="#14213D"></path><rect x="10" y="50" width="76" height="9" rx="2" fill="#e76f51"></rect>'
CLAVIS="$(source ../classclavis/fonte/simbolo.sh; sym $COR)"

{ head "ClassAtrium — logotipo principal"; cat <<M
<div style="width: 1440px; height: 900px; $ROOT; gap: 40px">
<div style="display: flex; justify-content: space-between; align-items: baseline"><p style="$EYE">ECOSSISTEMA DIGITAL DE APRENDIZAGEM CLASS</p><p style="$EYE">ENTRADA · ACOLHIMENTO · DISTRIBUIÇÃO</p></div>
<div style="flex-grow: 1; display: flex; align-items: center; justify-content: center">$(lock 230 124 $COR $N $T $N)</div>
<div style="display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 40px; font-size: 16px; line-height: 1.5; color: #2a3346">
<p style="margin: 0"><strong style="color: $N">A janela, de cortinas abertas.</strong> A mesma janela do ClassAtelier e do ClassAuthor, agora iluminada, com as cortinas abertas e amarradas. O vão entre elas e a travessa formam o A.</p>
<p style="margin: 0"><strong style="color: $T">O ponto coral é você.</strong> O usuário autenticado entrando pela luz: um convite, não uma vigilância.</p>
<p style="margin: 0"><strong style="color: $N">Três caminhos.</strong> Os três painéis de baixo levam às ferramentas, às aulas e aos recursos que o ClassClavis liberou.</p>
</div>
<div style="display: flex; align-items: center; gap: 36px; padding-top: 28px; border-top: 1px solid #e5dccb">
<p style="$EYE; width: 150px">NA FAMÍLIA</p>
$(fam "$AUTHOR" ClassAuthor 500)$(fam "$ATELIER" ClassAtelier 500)$(fam "$ACERVO" ClassAcervo 500)$(fam "$PUENTE" ClassPuente 500)$(fam "$CLAVIS" ClassClavis 500)$(fam "$(sym $COR)" ClassAtrium 800)
</div>
</div>
M
foot 900; } > $P/Main.dc.html

fig(){ echo "<figure style=\"margin: 0; display: flex; flex-direction: column; gap: 12px\"><div style=\"$TILE; $1\">$2</div><figcaption style=\"$CAP\">$3</figcaption></figure>"; }
{ head "ClassAtrium — versões"; cat <<V
<div style="width: 1440px; height: 900px; $ROOT; gap: 28px">
<h1 style="$H2">Versões do logotipo</h1>
<div style="flex-grow: 1; display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); grid-template-rows: repeat(2, minmax(0, 1fr)); gap: 24px">
$(fig "background: #ffffff; border: 1px solid #e5dccb" "$(vlock 112 44 $COR $N $T $N)" "Vertical · cores")
$(fig "background: #ffffff; border: 1px solid #e5dccb" "$(lock 80 40 $MONO $N $N $N)" "Horizontal · monocromática")
$(fig "background: $N" "$(lock 80 40 $NEG $K $C $K)" "Horizontal · negativa")
$(fig "background: $N" "$(vlock 112 44 $NEG $K $C $K)" "Vertical · negativa")
$(fig "background: #fbf6ec; border: 1px solid #e5dccb" "$(mk 200 'Símbolo' $COR)" "Somente símbolo · cores")
<figure style="margin: 0; display: flex; flex-direction: column; gap: 12px"><div style="flex-grow: 1; display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 12px"><div style="$TILE; background: #ffffff; border: 1px solid #e5dccb">$(mk 140 'Símbolo em uma cor' $MONO)</div><div style="$TILE; background: $N">$(mk 140 'Símbolo em uma cor, negativo' $MONONEG)</div></div><figcaption style="$CAP">Símbolo · uma cor, positivo e negativo</figcaption></figure>
</div>
</div>
V
foot 900; } > $P/Versoes.dc.html

{ head "ClassAtrium — favicon e ícones"; cat <<F
<div style="width: 1440px; height: 760px; $ROOT; flex-direction: row; gap: 64px">
<section style="flex: 1 1 0; display: flex; flex-direction: column; gap: 24px">
<h2 style="$H2">Do 512 ao 16 px</h2>
<div style="display: flex; align-items: flex-end; gap: 22px; padding: 24px; border-radius: 20px; background: #ffffff; border: 1px solid #e5dccb">$(mk 160 'Símbolo 160 px' $COR)$(mk 64 'Símbolo 64 px' $COR)$(mk 32 'Símbolo 32 px' $COR)$(mkmini 24 $COR)$(mkmini 16 $COR)</div>
<p style="margin: 0; $CAP">Símbolo completo de 512 a 32 px · versão reduzida em 24 e 16 px</p>
<div style="display: flex; gap: 36px; align-items: flex-start">
<svg width="240" height="240" viewBox="8 10 80 80" role="img" aria-label="Favicon ampliado sobre grade de 16 por 16" style="background: #ffffff; border: 1px solid #e5dccb"><defs><pattern id="px" x="8" y="10" width="5" height="5" patternUnits="userSpaceOnUse"><path d="M5 0V5H0" fill="none" stroke="#E76F51" stroke-width="0.2"></path></pattern></defs>$(mini $COR)<rect x="8" y="10" width="80" height="80" fill="url(#px)"></rect></svg>
<div style="display: flex; flex-direction: column; gap: 16px; max-width: 300px; $BODY">
<p style="margin: 0">No favicon, as dobras e as divisões de baixo somem. A travessa e as amarrações engrossam para 1 px inteiro e o ponto coral passa a ter 2,6 px. A janela, as cortinas abertas e o usuário continuam visíveis.</p>
<div style="display: flex; gap: 12px">
<div style="display: flex; align-items: center; gap: 10px; background: #ffffff; border: 1px solid #e5dccb; border-radius: 10px 10px 0 0; padding: 10px 14px">$(mkmini 16 $COR)<span style="font-size: 13px">ClassAtrium</span></div>
<div style="display: flex; align-items: center; gap: 10px; background: #1e2433; border-radius: 10px 10px 0 0; padding: 10px 14px">$(mkmini 16 $NEG)<span style="font-size: 13px; color: $K">ClassAtrium</span></div>
</div>
</div>
</div>
</section>
<section style="flex: 1 1 0; display: flex; flex-direction: column; gap: 24px">
<h2 style="$H2">Ícone de app</h2>
<div style="flex-grow: 1; display: flex; align-items: flex-end; gap: 28px; padding: 24px; border-radius: 20px; background: #e9e1d2">$(appi 220)$(appi 110)$(appi 60)</div>
<p style="margin: 0; $BODY; max-width: 560px">O mesmo quadrado creme e a mesma janela das outras marcas Class. Na tela inicial, a janela de cortinas abertas fica ao lado das ferramentas para as quais ela leva.</p>
</section>
</div>
F
foot 760; } > $P/Favicon.dc.html

sw(){ echo "<div style=\"display: flex; flex-direction: column; gap: 10px\"><div style=\"height: 110px; border-radius: 14px; background: $1; $4\"></div><p style=\"margin: 0; font-size: 17px; font-weight: 800\">$2</p><p style=\"margin: 0; font-size: 14px; line-height: 1.5; color: #2a3346\">$3</p></div>"; }
{ head "ClassAtrium — cores e tipografia"; cat <<PL
<div style="width: 1440px; height: 760px; $ROOT; gap: 34px">
<h2 style="$H2">Cores e tipografia</h2>
<div style="display: grid; grid-template-columns: repeat(6, minmax(0, 1fr)); gap: 18px">
$(sw $N "Azul-marinho #14213D" "A janela, os caixilhos e as cortinas." "")
$(sw $C "Coral #E76F51" "O usuário: o ponto ativo, e só ele." "")
$(sw $T "Coral texto #BF4C34" "“Atrium” e links sobre fundo claro." "")
$(sw $Y "Amarelo #F4B942" "A luz que entra pela janela." "")
$(sw $K "Creme #FFF8ED" "Dobras e amarrações das cortinas; fundo do ícone." "border: 1px solid #e5dccb; box-sizing: border-box")
$(sw "#FBF6EC" "Papel #FBF6EC" "Fundo das páginas e da imagem de compartilhamento." "border: 1px solid #e5dccb; box-sizing: border-box")
</div>
<div style="display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 24px; border-top: 1px solid #e5dccb; padding-top: 28px">
<div style="display: flex; flex-direction: column; gap: 8px"><p style="margin: 0; font-size: 60px; line-height: 1; font-weight: 800; letter-spacing: -0.04em">Class</p><p style="margin: 0; $CAP">DM Sans ExtraBold 800 · −0,04 em</p></div>
<div style="display: flex; flex-direction: column; gap: 8px"><p style="margin: 0; font-size: 60px; line-height: 1; font-family: Newsreader, Georgia, serif; font-style: italic; color: $T">Atrium</p><p style="margin: 0; $CAP">Newsreader Italic 400 · coral texto</p></div>
<div style="display: flex; flex-direction: column; gap: 8px; justify-content: flex-end"><p style="margin: 0; font-family: 'DM Mono', monospace; font-size: 18px; letter-spacing: 0.24em">$SUB</p><p style="margin: 0; $CAP">DM Mono 400 · caixa-alta · +0,24 em</p></div>
</div>
</div>
PL
foot 760; } > $P/Paleta.dc.html
