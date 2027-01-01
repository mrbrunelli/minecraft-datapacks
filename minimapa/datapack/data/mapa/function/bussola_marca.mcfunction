$data modify storage mapa:t i set value {cor:"$(c)"}
execute store result score #k mm.v run data get storage mapa:t ml[0].t
execute store result storage mapa:t i.k int 1 run scoreboard players add #k mm.v 3
$execute facing $(x) $(y) $(z) run function mapa:bussola_icone
