execute store result score #g mm.v run data get entity @s Rotation[0]
scoreboard players add #g mm.v 180
scoreboard players operation #g mm.v %= #360 mm.v
execute store result storage mapa:t u.g int 1 run scoreboard players get #g mm.v
# Icones das marcacoes e dos pings na direcao certa
data modify storage mapa:t u.s set value [{text:""}]
scoreboard players operation #dim mm.v = @s mm.dim
data modify storage mapa:t ml set from storage mapa:marcas l
execute if data storage mapa:t ml[0] run function mapa:bussola_marcas
execute as @e[type=minecraft:text_display,tag=ping.texto,distance=0..] facing entity @s feet run function mapa:bussola_ping
scoreboard players set #n mm.v 1
execute if score #g mm.v matches 10.. run scoreboard players set #n mm.v 2
execute if score #g mm.v matches 100.. run scoreboard players set #n mm.v 3
execute store result storage mapa:t u.n int 1 run scoreboard players get #n mm.v
scoreboard players operation #g mm.v /= #2 mm.v
execute store result storage mapa:t u.k int 1 run scoreboard players get #g mm.v
data modify storage mapa:t u.o set from storage mapa:t a.o
function mapa:bussola2 with storage mapa:t u
function mapa:bussola3 with storage mapa:t u
