execute unless score @s mm.esq matches 2..1000 run tag @s add mm.semlado
execute if entity @s[tag=mm.semlado] run scoreboard players set @s mm.esq 473
execute if entity @s[tag=mm.semlado] run function mapa:tamanho_padrao
execute if entity @s[tag=mm.semlado] run function mapa:menu
tag @s remove mm.semlado
scoreboard players set @s mm.lin -1
tag @s remove mm.ok
tag @s add mm.on
