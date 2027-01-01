data modify storage mapa:t y set value {}
scoreboard players operation #x mm.v = @s mm.gx
function mapa:grande/colunas
scoreboard players operation #z mm.v = @s mm.gz0
execute store result storage mapa:t y.z int 1 run scoreboard players operation #z mm.v += @s mm.gb
execute store result storage mapa:t y.d int 1 run scoreboard players get @s mm.gd
data modify storage mapa:t j set value {}
data modify storage mapa:t j.o set from storage mapa:t a.o
scoreboard players operation #n mm.v = @s mm.gb
execute if score @s mm.gl matches 0 run scoreboard players operation #n mm.v *= #32 mm.v
execute if score @s mm.gl matches 1 run scoreboard players operation #n mm.v *= #16 mm.v
execute if score @s mm.gl matches 2 run scoreboard players operation #n mm.v *= #4 mm.v
execute if score @s mm.gl matches 0 run function mapa:grande/faixa0
execute if score @s mm.gl matches 1 run function mapa:grande/faixa1
execute if score @s mm.gl matches 2 run function mapa:grande/faixa2
scoreboard players add @s mm.gb 1
execute if score #n mm.v matches 96.. run function mapa:grande/mostra with storage mapa:t a
