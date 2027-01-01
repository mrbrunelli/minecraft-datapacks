# Marca no mapa de todos o lugar onde o jogador morreu
scoreboard players set @s mm.morte 0
execute if score @s mm.gr matches 1 run function mapa:grande/fechar
# Cada jogador tem um numero fixo (a vaga muda quando ele sai e volta)
execute unless score @s mm.pid matches 1.. run scoreboard players add #pid mm.ma 1
execute unless score @s mm.pid matches 1.. run scoreboard players operation @s mm.pid = #pid mm.ma
data remove storage mapa:t mo
data modify storage mapa:t mo.l set from entity @s LastDeathLocation
execute unless data storage mapa:t mo.l.pos run return 0
# 24 + 3 = icone 27, a lapide
scoreboard players add #marca mm.ma 1
data modify storage mapa:t m set value {t:24,n:"Morte",d:0}
execute if data storage mapa:t mo.l{dimension:"minecraft:the_nether"} run data modify storage mapa:t m.d set value 1
execute if data storage mapa:t mo.l{dimension:"minecraft:the_end"} run data modify storage mapa:t m.d set value 2
execute store result storage mapa:t m.id int 1 run scoreboard players get #marca mm.ma
execute store result storage mapa:t m.p int 1 run scoreboard players get @s mm.pid
data modify storage mapa:t m.x set from storage mapa:t mo.l.pos[0]
data modify storage mapa:t m.y set from storage mapa:t mo.l.pos[1]
data modify storage mapa:t m.z set from storage mapa:t mo.l.pos[2]
# Mesma cor que o jogador tem no mapa dos amigos
data modify storage mapa:t e.cor set value "white"
execute store result storage mapa:t e.i int 1 run scoreboard players get @s mm.id
execute if score @s mm.id matches 1..16 run function mapa:cor_amigo with storage mapa:t e
data modify storage mapa:t m.c set from storage mapa:t e.cor
data modify storage mapa:t m.w set from storage mapa:t mo.l.dimension
data modify storage mapa:marcas l append from storage mapa:t m
function mapa:morte/limite with storage mapa:t m
tag @s add mm.morto
function mapa:morte/placa with storage mapa:t m
tag @s remove mm.morto
