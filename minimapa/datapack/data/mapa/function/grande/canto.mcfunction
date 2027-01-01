# Pedaco do atlas no canto de cima do mapa
execute store result score #x mm.v run data get entity @s Pos[0]
execute store result score #z mm.v run data get entity @s Pos[2]

scoreboard players add #x mm.v 32
scoreboard players operation #x mm.v /= #64 mm.v
# O mapa perto tem 3 pedacos de altura: o do jogador fica no meio
execute unless score @s mm.gz matches 0 run scoreboard players add #z mm.v 32
scoreboard players operation #z mm.v /= #64 mm.v
execute if score @s mm.gz matches 0 run scoreboard players remove #x mm.v 3
execute if score @s mm.gz matches 0 run scoreboard players remove #z mm.v 1
execute if score @s mm.gz matches 1 run scoreboard players remove #x mm.v 6
execute if score @s mm.gz matches 1 run scoreboard players remove #z mm.v 3
execute if score @s mm.gz matches 2 run scoreboard players remove #x mm.v 24
execute if score @s mm.gz matches 2 run scoreboard players remove #z mm.v 12
