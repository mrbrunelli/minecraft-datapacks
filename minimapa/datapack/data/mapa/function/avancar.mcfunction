scoreboard players add @s mm.lin 1
execute if score @s mm.lin matches 33.. run function mapa:pronto with storage mapa:t a
execute unless score @s mm.lin matches 1..32 run function mapa:centro
execute store result storage mapa:t a.l int 1 run scoreboard players get @s mm.lin
execute store result storage mapa:t a.q int 1 run scoreboard players get @s mm.zq
execute store result storage mapa:t a.x int 1 run scoreboard players get @s mm.x
scoreboard players operation #z mm.v = @s mm.lin
scoreboard players operation #z mm.v *= @s mm.zq
scoreboard players operation #z mm.v += @s mm.z
execute store result storage mapa:t a.z int 1 run scoreboard players get #z mm.v
execute store result storage mapa:t a.y int 1 run data get entity @s Pos[1]
data modify storage mapa:t a.m set value "s"
execute if score @s mm.cav matches 1 run data modify storage mapa:t a.m set value "c"
function mapa:ler with storage mapa:t a
data modify storage mapa:t c.o set from storage mapa:t a.o
data modify storage mapa:t c.l set from storage mapa:t a.l
function mapa:guardar with storage mapa:t c
