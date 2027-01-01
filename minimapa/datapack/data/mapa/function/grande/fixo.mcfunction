$data modify storage mapa:t e merge value {k:$(k),cor:"$(c)"}
execute store result score #x mm.v run data get entity @s Pos[0]
execute store result score #z mm.v run data get entity @s Pos[2]
function mapa:grande/poe
