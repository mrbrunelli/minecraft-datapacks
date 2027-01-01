# O dia do jogo comeca as 6h
execute store result score #h mm.v run time of minecraft:overworld query time
scoreboard players add #h mm.v 6000
scoreboard players operation #h mm.v %= #24000 mm.v
scoreboard players operation #m mm.v = #h mm.v
scoreboard players operation #m mm.v %= #1000 mm.v
scoreboard players operation #m mm.v *= #60 mm.v
scoreboard players operation #m mm.v /= #1000 mm.v
scoreboard players operation #h mm.v /= #1000 mm.v
execute store result storage mapa:t g.h int 1 run scoreboard players get #h mm.v
execute store result storage mapa:t g.m int 1 run scoreboard players get #m mm.v
data modify storage mapa:t q.s set value ""
execute if score #h mm.v matches 6..18 run data modify storage mapa:t q.s set value ""
function mapa:hora with storage mapa:t g
