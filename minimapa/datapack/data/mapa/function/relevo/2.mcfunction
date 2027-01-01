# 0 = mais escuro (o norte e bem mais alto) ... 4 = mais claro
execute unless block ~ ~1 ~-2 #mapa:passa unless block ~ ~3 ~-2 #mapa:passa run return run function mapa:cor/0/topo
execute unless block ~ ~1 ~-2 #mapa:passa run return run function mapa:cor/1/topo
execute if block ~ ~ ~-2 #mapa:passa if block ~ ~-2 ~-2 #mapa:passa run return run function mapa:cor/4/topo
execute if block ~ ~ ~-2 #mapa:passa run return run function mapa:cor/3/topo
function mapa:cor/2/topo
