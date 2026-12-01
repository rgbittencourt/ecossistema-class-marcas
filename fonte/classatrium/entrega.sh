# Monta a pasta entrega/. Uso: bash fonte/entrega.sh <python-com-fonttools-e-uharfbuzz> <pasta-das-fontes>
set -e
PY="$1"; FONTES="$2"
rm -rf entrega && mkdir -p entrega/svg entrega/png entrega/web entrega/tokens
cp classatrium-simbolo*.svg classatrium-icone-*.svg classatrium-apple-touch.svg favicon.svg entrega/svg/
args=""; for f in classatrium-logo-horizontal classatrium-logo-horizontal-mono classatrium-logo-horizontal-negativo classatrium-logo-vertical classatrium-logo-vertical-negativo classatrium-og; do args="$args $f.svg entrega/svg/$f.svg"; done
"$PY" -I fonte/contornos.py "$FONTES" $args
R="bash fonte/render.sh"; S=entrega/svg; P=entrega/png; Wb=entrega/web
for s in 1024 512; do $R $S/classatrium-icone-app.svg $P/classatrium-icone-app-$s.png $s $s; done
$R $S/classatrium-icone-app.svg $Wb/icon-192.png 192 192; cp $P/classatrium-icone-app-512.png $Wb/icon-512.png
$R $S/classatrium-icone-maskable.svg $Wb/icon-maskable-192.png 192 192
$R $S/classatrium-icone-maskable.svg $Wb/icon-maskable-512.png 512 512
$R $S/classatrium-apple-touch.svg $Wb/apple-touch-icon.png 180 180
$R $S/favicon.svg $P/favicon-256.png 256 256
for s in 512 64 32; do $R $S/classatrium-simbolo.svg $P/classatrium-simbolo-$s.png $s $s; done
$R $S/classatrium-simbolo-negativo.svg $P/classatrium-simbolo-negativo-512.png 512 512
$R $S/classatrium-simbolo-mono.svg $P/classatrium-simbolo-mono-512.png 512 512
$R $S/classatrium-logo-horizontal.svg $P/classatrium-logo-horizontal.png 940 256
$R $S/classatrium-logo-horizontal-mono.svg $P/classatrium-logo-horizontal-mono.png 940 256
$R $S/classatrium-logo-horizontal-negativo.svg $P/classatrium-logo-horizontal-negativo.png 1020 336
$R $S/classatrium-logo-vertical.svg $P/classatrium-logo-vertical.png 800 600
$R $S/classatrium-logo-vertical-negativo.svg $P/classatrium-logo-vertical-negativo.png 880 680
$R $S/classatrium-og.svg $P/classatrium-og-1200x630.png 1200 630; cp $P/classatrium-og-1200x630.png $Wb/og-image.png
cp $S/favicon.svg $Wb/favicon.svg
cp -r fonte/base/. entrega/
# ---------- marcas de todas as ferramentas do ecossistema
E=entrega/ecossistema
"$PY" -I fonte/ecossistema.py "$FONTES" "$E"
for d in $E/class*/; do id=$(basename $d); w=$(cat $d/_largura.txt); rm $d/_largura.txt
  for s in 512 192 96 48; do $R $d/$id-icone.svg $d/$id-icone-$s.png $s $s; done
  $R $d/$id-logo-horizontal.svg $d/$id-logo-horizontal.png $((w*2)) 256
done
$R $E/ecossistema-familia.svg $E/ecossistema-familia.png 1600 1000
for f in $E/ecossistema-class-assinatura*.svg; do w=$(grep -o 'viewBox="0 0 [0-9]*' $f | grep -o '[0-9]*$'); $R $f ${f%.svg}.png $((w*2)) 256; done
