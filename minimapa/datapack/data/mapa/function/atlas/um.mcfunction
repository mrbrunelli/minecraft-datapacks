function mapa:dimensao
execute unless score @s mm.td = @s mm.dim run scoreboard players set @s mm.ar 0
scoreboard players set #tent mm.v 5
execute if score @s mm.ar matches 0 unless function mapa:atlas/escolhe run return 0
execute store result storage mapa:t w.tx int 1 run scoreboard players get @s mm.tx
execute store result storage mapa:t w.tz int 1 run scoreboard players get @s mm.tz
execute store result storage mapa:t w.d int 1 run scoreboard players get @s mm.dim
execute store result storage mapa:t w.r int 1 run scoreboard players get @s mm.ar
scoreboard players operation #x mm.v = @s mm.tx
scoreboard players operation #x mm.v *= #64 mm.v
execute store result storage mapa:t w.x int 1 run scoreboard players add #x mm.v 1
scoreboard players operation #z mm.v = @s mm.tz
scoreboard players operation #z mm.v *= #32 mm.v
scoreboard players operation #z mm.v += @s mm.ar
scoreboard players operation #z mm.v *= #2 mm.v
execute store result storage mapa:t w.z int 1 run scoreboard players add #z mm.v 1
execute store result storage mapa:t w.y int 1 run data get entity @s Pos[1]
data modify storage mapa:t w.m set value "s"
execute if score @s mm.dim matches 1 run data modify storage mapa:t w.m set value "c"
function mapa:atlas/linha with storage mapa:t w
scoreboard players add @s mm.ar 1
execute if score @s mm.ar matches 32.. run function mapa:atlas/pronto
