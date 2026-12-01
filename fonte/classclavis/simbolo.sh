# Símbolo ClassClavis na grade 96 da família Class.
# Janela em arco com vidro em quatro partes e painel aceso (como ClassAtelier/ClassAuthor)
# + chave por cima, inclinada, no lugar da caneta do ClassAuthor.
N='#14213D'; C='#E76F51'; T='#BF4C34'; Y='#F4B942'; K='#FFF8ED'
keygeo(){ # $1 cor  $2 largura extra do traço (contorno/halo)
  local w=$((10 + $2)) e=$(echo "$2" | awk '{print $1/2}')
  echo "<path d=\"M12.12 -33A14 14 0 1 0 0 -12V31\" fill=\"none\" stroke=\"$1\" stroke-width=\"$w\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></path>"
  echo "<path d=\"M4 12H17V18H4ZM4 21H13V27H4ZM4 30H17V36H4Z\" fill=\"$1\" stroke=\"$1\" stroke-width=\"$2\" stroke-linejoin=\"round\"></path>"
}
sym(){ # arco linhas painel chave contorno nucleo halo
  echo "<path d=\"M16 88V44A32 32 0 0 1 80 44V88Z\" fill=\"$1\"></path><path d=\"M48 12V88M16 52H80\" stroke=\"$2\" stroke-width=\"3\"></path><path d=\"M48 52H80V88H48Z\" fill=\"$3\"></path>"
  echo "<g transform=\"translate(51 52) rotate(-28) scale(0.74)\">"
  keygeo "$7" 11; keygeo "$5" 4; keygeo "$4" 0
  echo "<circle cx=\"0\" cy=\"-26\" r=\"5\" fill=\"$6\"></circle></g>"
}
# versão reduzida (favicon): só o arco e a chave, traço de 2 px a 16 px
mini(){ # arco chave nucleo
  echo "<path d=\"M16 88V44A32 32 0 0 1 80 44V88Z\" fill=\"$1\"></path><path d=\"M60.12 29A14 14 0 1 0 48 50V84\" fill=\"none\" stroke=\"$2\" stroke-width=\"10\" stroke-linejoin=\"round\"></path><path d=\"M52 58H65V64H52ZM52 68H61V74H52ZM52 78H65V84H52Z\" fill=\"$2\"></path><circle cx=\"48\" cy=\"36\" r=\"5\" fill=\"$3\"></circle>"
}
COR="$N $K $C $Y $N $C $K"          # cores, sobre creme
MONO="$N $K $N $K $N $N $K"         # uma cor
NEG="$K $N $C $Y $N $C $N"          # negativa, sobre marinho
