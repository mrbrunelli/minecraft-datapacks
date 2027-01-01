scoreboard players operation #x mm.v -= #bx mm.v
scoreboard players operation #x mm.v /= #q mm.v
scoreboard players operation #z mm.v -= #bz mm.v
scoreboard players operation #z mm.v /= #q mm.v
scoreboard players operation #z mm.v /= #2 mm.v
execute if score #x mm.v matches ..-1 run scoreboard players set #x mm.v 0
execute if score #x mm.v matches 192.. run scoreboard players set #x mm.v 191
execute if score #z mm.v matches ..-1 run scoreboard players set #z mm.v 0
execute if score #z mm.v matches 48.. run scoreboard players set #z mm.v 47
execute store result storage mapa:t e.c int 1 run scoreboard players get #x mm.v
execute store result storage mapa:t e.r int 1 run scoreboard players get #z mm.v
function mapa:grande/poe2 with storage mapa:t e
function mapa:grande/poe3 with storage mapa:t e
