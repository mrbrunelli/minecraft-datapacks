# Marca onde o jogador esta ou, se ele tiver um ping ativo, no ping
execute store result score #n mm.v run data get storage mapa:marcas l
execute store result score #k mm.v if data storage mapa:marcas l[{t:24}]
scoreboard players operation #n mm.v -= #k mm.v
execute if score #n mm.v matches 40.. run return run tellraw @s {text:"Ja existem 40 marcacoes. Apague alguma antes.",color:"red"}
function mapa:dimensao
tag @s add mm.autor
execute as @e[type=minecraft:text_display,tag=ping.texto,distance=0..] if score @s ping.id = @a[tag=mm.autor,limit=1] ping.id run tag @s add mm.alvo
scoreboard players add #marca mm.ma 1
scoreboard players operation #k mm.v = #c mm.v
scoreboard players remove #k mm.v 1021
data modify storage mapa:t m set value {}
execute store result storage mapa:t m.t int 1 run scoreboard players get #k mm.v
execute store result storage mapa:t m.id int 1 run scoreboard players get #marca mm.ma
execute store result storage mapa:t m.d int 1 run scoreboard players get @s mm.dim
execute if entity @e[type=minecraft:text_display,tag=mm.alvo] at @e[type=minecraft:text_display,tag=mm.alvo,limit=1] run function mapa:marca/lugar
execute unless data storage mapa:t m.x at @s run function mapa:marca/lugar
function mapa:marca/nome with storage mapa:t m
data modify storage mapa:marcas l append from storage mapa:t m
execute if entity @e[type=minecraft:text_display,tag=mm.alvo] at @e[type=minecraft:text_display,tag=mm.alvo,limit=1] run function mapa:marca/placa with storage mapa:t m
execute unless entity @e[type=minecraft:text_display,tag=mm.alvo] at @s run function mapa:marca/placa with storage mapa:t m
function mapa:marca/aviso with storage mapa:t m
tag @e[type=minecraft:text_display,tag=mm.alvo] remove mm.alvo
tag @s remove mm.autor
