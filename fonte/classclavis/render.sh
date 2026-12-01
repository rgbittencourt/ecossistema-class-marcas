# render.sh  <svg>  <png>  <largura> <altura>   — renderiza com o Edge, fundo transparente, fontes do Google
EDGE="/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
W="$(cygpath -m "${TEMP:-/tmp}")/cc-render"; mkdir -p "$W"
SVG="$(sed -e "0,/<svg /s//<svg width=\"$3\" height=\"$4\" style=\"display:block\" /" "$1")"
cat > "$W/r.html" <<H
<html><head><meta charset="utf-8"><link href="https://fonts.googleapis.com/css2?family=DM+Mono&family=DM+Sans:wght@400;800&family=Newsreader:ital,wght@1,400&display=swap" rel="stylesheet">
<style>html,body{margin:0;background:transparent;overflow:hidden}</style></head><body>$SVG</body></html>
H
"$EDGE" --headless --disable-gpu --hide-scrollbars --default-background-color=00000000 --window-size=$3,$4 --virtual-time-budget=4000 --screenshot="$W/out.png" "file:///$W/r.html" >/dev/null 2>&1
mv -f "$W/out.png" "$2"
