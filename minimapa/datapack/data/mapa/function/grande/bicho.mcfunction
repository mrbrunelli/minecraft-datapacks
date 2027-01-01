execute store result score #x mm.v run data get entity @s Pos[0]
scoreboard players operation #x mm.v -= #bx mm.v
scoreboard players operation #x mm.v /= #q mm.v
execute unless score #x mm.v matches 0..191 run return 0
execute store result score #z mm.v run data get entity @s Pos[2]
scoreboard players operation #z mm.v -= #bz mm.v
scoreboard players operation #z mm.v /= #q mm.v
scoreboard players operation #z mm.v /= #2 mm.v
execute unless score #z mm.v matches 0..47 run return 0
execute store result storage mapa:t e.c int 1 run scoreboard players get #x mm.v
execute store result storage mapa:t e.r int 1 run scoreboard players get #z mm.v
execute unless score @s mm.tipo matches 0.. run function mapa:classificar
$data modify storage mapa:t e.k set value $(k)
execute if score @s mm.tipo matches 0..79 store result storage mapa:t e.k int 1 run scoreboard players get @s mm.tipo
function mapa:grande/bicho2 with storage mapa:t e
function mapa:grande/bicho3 with storage mapa:t e
