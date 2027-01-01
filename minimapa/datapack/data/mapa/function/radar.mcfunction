data modify storage mapa:t p set value [{text:""}]
scoreboard players operation #bx mm.v = @s mm.bx
scoreboard players operation #bz mm.v = @s mm.bz
scoreboard players operation #q mm.v = @s mm.zb
# O alcance dos bichos acompanha o zoom
execute if score #q mm.v matches 1 run function mapa:bichos {d:24}
execute if score #q mm.v matches 2 run function mapa:bichos {d:46}
execute if score #q mm.v matches 4 run function mapa:bichos {d:92}
execute if score #q mm.v matches 8 run function mapa:bichos {d:140}
data modify storage mapa:t ml set from storage mapa:marcas l
scoreboard players operation #dim mm.v = @s mm.dim
execute if data storage mapa:t ml[0] run function mapa:marca/mini
execute as @e[type=minecraft:text_display,tag=ping.texto,distance=0..] run function mapa:fixo {k:2,c:"aqua"}
tag @s add mm.eu
execute as @a[tag=!mm.eu,gamemode=!spectator,distance=0..] run function mapa:amigo
tag @s remove mm.eu
execute store result score #g mm.v run data get entity @s Rotation[0] 10
scoreboard players add #g mm.v 112
scoreboard players operation #g mm.v /= #225 mm.v
scoreboard players operation #g mm.v %= #16 mm.v
execute store result storage mapa:t g.k int 1 run scoreboard players get #g mm.v
function mapa:girar with storage mapa:t g
execute store result storage mapa:t q.x int 1 run data get entity @s Pos[0]
execute store result storage mapa:t q.y int 1 run data get entity @s Pos[1]
execute store result storage mapa:t q.z int 1 run data get entity @s Pos[2]
function mapa:numeros with storage mapa:t q
function mapa:relogio
execute store result storage mapa:t q.n int 1 run data get storage mapa:t txt
execute store result storage mapa:t q.e int 1 run scoreboard players get @s mm.esq
data modify storage mapa:t q.o set from storage mapa:t a.o
function mapa:juntar with storage mapa:t q
function mapa:enviar with storage mapa:t f
