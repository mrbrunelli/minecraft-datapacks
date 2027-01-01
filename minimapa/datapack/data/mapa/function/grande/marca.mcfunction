execute store result score #k mm.v run data get storage mapa:t ml[0].t
execute store result storage mapa:t e.k int 1 run scoreboard players add #k mm.v 3
data modify storage mapa:t e.cor set from storage mapa:t ml[0].c
execute store result score #x mm.v run data get storage mapa:t ml[0].x
execute store result score #z mm.v run data get storage mapa:t ml[0].z
function mapa:grande/poe
