execute store result score #x mm.v run data get entity @s Pos[0]
scoreboard players operation #x mm.v -= #bx mm.v
scoreboard players operation #x mm.v /= #q mm.v
execute store result score #z mm.v run data get entity @s Pos[2]
scoreboard players operation #z mm.v -= #bz mm.v
scoreboard players operation #z mm.v /= #q mm.v
execute if score #x mm.v matches ..-1 run scoreboard players set #x mm.v 0
execute if score #x mm.v matches 33.. run scoreboard players set #x mm.v 32
execute if score #z mm.v matches ..-1 run scoreboard players set #z mm.v 0
execute if score #z mm.v matches 33.. run scoreboard players set #z mm.v 32
execute store result storage mapa:t e.c int 1 run scoreboard players get #x mm.v
execute store result storage mapa:t e.r int 1 run scoreboard players get #z mm.v
$data modify storage mapa:t e.t set value "$(t)"
function mapa:marcar with storage mapa:t e
