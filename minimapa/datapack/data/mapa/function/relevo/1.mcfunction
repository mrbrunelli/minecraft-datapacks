# 0 = mais escuro (o norte e bem mais alto) ... 4 = mais claro
execute unless block ~ ~1 ~-1 #mapa:passa unless block ~ ~2 ~-1 #mapa:passa run return run function mapa:cor/0/topo
execute unless block ~ ~1 ~-1 #mapa:passa run return run function mapa:cor/1/topo
execute if block ~ ~ ~-1 #mapa:passa if block ~ ~-1 ~-1 #mapa:passa run return run function mapa:cor/4/topo
execute if block ~ ~ ~-1 #mapa:passa run return run function mapa:cor/3/topo
function mapa:cor/2/topo
