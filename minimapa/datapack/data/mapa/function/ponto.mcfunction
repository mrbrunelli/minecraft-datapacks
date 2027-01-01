execute store result score #x mm.v run data get entity @s Pos[0]
scoreboard players operation #x mm.v -= #bx mm.v
scoreboard players operation #x mm.v /= #q mm.v
execute store result score #z mm.v run data get entity @s Pos[2]
scoreboard players operation #z mm.v -= #bz mm.v
scoreboard players operation #z mm.v /= #q mm.v
execute unless score #x mm.v matches 0..32 run return 0
execute unless score #z mm.v matches 0..32 run return 0
execute store result storage mapa:t e.c int 1 run scoreboard players get #x mm.v
execute store result storage mapa:t e.r int 1 run scoreboard players get #z mm.v
execute unless entity @s[type=minecraft:player] unless score @s mm.tipo matches 0.. run function mapa:classificar
execute store result storage mapa:t e.k int 1 run scoreboard players get @s mm.tipo
execute if score @s mm.tipo matches 0..98 run return run function mapa:marcar_cara with storage mapa:t e
$data modify storage mapa:t e.t set value "$(t)"
function mapa:marcar with storage mapa:t e
