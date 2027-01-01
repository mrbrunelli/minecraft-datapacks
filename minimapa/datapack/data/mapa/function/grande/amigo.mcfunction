execute store result storage mapa:t e.i int 1 run scoreboard players get @s mm.id
function mapa:cor_amigo with storage mapa:t e
data modify storage mapa:t e.k set value 0
execute store result score #x mm.v run data get entity @s Pos[0]
execute store result score #z mm.v run data get entity @s Pos[2]
function mapa:grande/poe
function mapa:grande/legenda with storage mapa:t e
