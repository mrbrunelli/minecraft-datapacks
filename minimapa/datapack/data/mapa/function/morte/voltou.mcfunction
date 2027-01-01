# O dono chegou a ate 4 blocos de onde morreu: a marca some. Usa as coordenadas guardadas, nao a placa
function mapa:dimensao
execute store result storage mapa:t h.p int 1 run scoreboard players get @s mm.pid
data modify storage mapa:t ms set value []
function mapa:morte/minhas with storage mapa:t h
execute if data storage mapa:t ms[0] run function mapa:morte/confere with storage mapa:t ms[0]
