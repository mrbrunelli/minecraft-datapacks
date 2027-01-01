# So entra se estiver a ate 66 graus do centro
execute summon minecraft:marker run function mapa:angulo
scoreboard players add #r mm.v 426
scoreboard players operation #r mm.v -= #g mm.v
scoreboard players operation #r mm.v %= #360 mm.v
execute unless score #r mm.v matches 0..132 run return 0
execute store result storage mapa:t i.r int 1 run scoreboard players get #r mm.v
function mapa:bussola_poe with storage mapa:t i
function mapa:bussola_poe2 with storage mapa:t i
