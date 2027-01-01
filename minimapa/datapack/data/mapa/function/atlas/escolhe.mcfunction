# Percorre os 25 pedacos de 64x64 em volta do jogador, do mais perto ao mais longe
execute if score #tent mm.v matches ..0 run return fail
scoreboard players remove #tent mm.v 1
execute store result storage mapa:t w.k int 1 run scoreboard players get @s mm.at
function mapa:atlas/alvo with storage mapa:t w
execute store result score @s mm.tx run data get entity @s Pos[0]
scoreboard players operation @s mm.tx /= #64 mm.v
execute store result storage mapa:t w.tx int 1 run scoreboard players operation @s mm.tx += #x mm.v
execute store result score @s mm.tz run data get entity @s Pos[2]
scoreboard players operation @s mm.tz /= #64 mm.v
execute store result storage mapa:t w.tz int 1 run scoreboard players operation @s mm.tz += #z mm.v
scoreboard players operation @s mm.td = @s mm.dim
execute store result storage mapa:t w.d int 1 run scoreboard players get @s mm.dim
scoreboard players operation #x mm.v = @s mm.tx
execute store result storage mapa:t w.x int 1 run scoreboard players operation #x mm.v *= #64 mm.v
scoreboard players operation #z mm.v = @s mm.tz
execute store result storage mapa:t w.z int 1 run scoreboard players operation #z mm.v *= #64 mm.v
scoreboard players set #ok mm.v 0
function mapa:atlas/pode with storage mapa:t w
execute if score #ok mm.v matches 1 run return 1
function mapa:atlas/proximo
return run function mapa:atlas/escolhe
