# Símbolo ClassAtrium na grade 96 da família Class.
# A janela em arco do ClassAtelier/ClassAuthor, iluminada por dentro, com as cortinas abertas e amarradas.
# O vão entre as cortinas e a travessa sugerem o A; os três painéis de baixo são os três caminhos;
# o ponto coral é o usuário autenticado entrando pelo painel do meio.
N='#14213D'; C='#E76F51'; T='#BF4C34'; Y='#F4B942'; K='#FFF8ED'
ARCO='M16 88V44A32 32 0 0 1 80 44V88Z'
VIDRO='M21 88V44A27 27 0 0 1 75 44V88Z'
CORT_E='M20 88V44A28 28 0 0 1 43 16.45V17.5C43 40 31 54 27 64V88Z'
CORT_D='M76 88V44A28 28 0 0 0 53 16.45V17.5C53 40 65 54 69 64V88Z'
sym(){ # arco luz caixilhos cortina laco ponto
  echo "<path d=\"$ARCO\" fill=\"$1\"></path><path d=\"$VIDRO\" fill=\"$2\"></path><path d=\"M21 52H75M40 52V88M56 52V88\" stroke=\"$3\" stroke-width=\"3\"></path><path d=\"$CORT_E\" fill=\"$4\"></path><path d=\"$CORT_D\" fill=\"$4\"></path><path d=\"M34 21C34 38 28 50 24 60M62 21C62 38 68 50 72 60\" fill=\"none\" stroke=\"$5\" stroke-width=\"1.6\" stroke-linecap=\"round\"></path><path d=\"M20 64H30M76 64H66\" stroke=\"$5\" stroke-width=\"4\" stroke-linecap=\"round\"></path><circle cx=\"48\" cy=\"71\" r=\"4.5\" fill=\"$6\"></circle>"
}
# versão reduzida (favicon, até 24 px): sem dobras nem divisões de baixo; travessa e ponto reforçados
mini(){ # arco luz caixilhos cortina laco ponto
  echo "<path d=\"$ARCO\" fill=\"$1\"></path><path d=\"$VIDRO\" fill=\"$2\"></path><path d=\"M21 52H75\" stroke=\"$3\" stroke-width=\"5\"></path><path d=\"$CORT_E\" fill=\"$4\"></path><path d=\"$CORT_D\" fill=\"$4\"></path><path d=\"M20 66H30M76 66H66\" stroke=\"$5\" stroke-width=\"5\" stroke-linecap=\"round\"></path><circle cx=\"48\" cy=\"72\" r=\"6.5\" fill=\"$6\"></circle>"
}
COR="$N $Y $N $N $K $C"      # cores, sobre creme
MONO="$N $K $N $N $K $N"     # uma cor, positivo
NEG="$K $Y $N $N $K $C"      # negativa, sobre marinho
MONONEG="$K $N $K $K $N $K"  # uma cor, negativo
