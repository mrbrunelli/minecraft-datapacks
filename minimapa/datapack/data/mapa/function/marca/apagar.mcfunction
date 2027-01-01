# Apaga a marcacao mais proxima nesta dimensao
function mapa:dimensao
execute store result score #px mm.v run data get entity @s Pos[0]
execute store result score #pz mm.v run data get entity @s Pos[2]
scoreboard players operation #dim mm.v = @s mm.dim
scoreboard players set #melhor mm.v 2147483647
data remove storage mapa:t m
data modify storage mapa:t ml set from storage mapa:marcas l
execute if data storage mapa:t ml[0] run function mapa:marca/perto
execute unless data storage mapa:t m run return run tellraw @s {text:"Nenhuma marcacao nesta dimensao.",color:"gray"}
function mapa:marca/apagar2 with storage mapa:t m
execute as @e[type=minecraft:text_display,tag=mapa.placa] run function mapa:marca/confere
