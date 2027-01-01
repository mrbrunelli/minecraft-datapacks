# O zoom mais afastado so vale a pena com bastante mapa: 150 pedacos de 64x64 nesta dimensao
function mapa:dimensao
scoreboard players set #n mm.v 0
execute if score @s mm.dim matches 0 store result score #n mm.v run data get storage mapa:atlas d0
execute if score @s mm.dim matches 1 store result score #n mm.v run data get storage mapa:atlas d1
execute if score @s mm.dim matches 2 store result score #n mm.v run data get storage mapa:atlas d2
execute if score #n mm.v matches ..149 run scoreboard players set @s mm.gz 0
