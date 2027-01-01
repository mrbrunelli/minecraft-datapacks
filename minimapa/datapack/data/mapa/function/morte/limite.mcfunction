# Guarda so as 3 ultimas mortes de cada jogador
data modify storage mapa:t ms set value []
function mapa:morte/minhas with storage mapa:t m
execute if data storage mapa:t ms[3] run function mapa:morte/apaga with storage mapa:t ms[0]
