# Cada amigo tem a cor da sua vaga; fora do mapa, vira um quadradinho na borda
execute store result score #x mm.v run data get entity @s Pos[0]
execute store result score #z mm.v run data get entity @s Pos[2]
function mapa:grade
execute store result storage mapa:t e.k int 1 run scoreboard players get #fora mm.v
execute store result storage mapa:t e.i int 1 run scoreboard players get @s mm.id
function mapa:cor_amigo with storage mapa:t e
function mapa:icone with storage mapa:t e
