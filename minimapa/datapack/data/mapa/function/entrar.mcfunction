# Cada jogador online ocupa uma das 16 vagas; quem sai libera a dele
scoreboard players set @s mm.saiu 0
scoreboard players reset @s mm.id
scoreboard players set #vaga mm.v 0
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=1}] run scoreboard players set #vaga mm.v 1
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=2}] run scoreboard players set #vaga mm.v 2
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=3}] run scoreboard players set #vaga mm.v 3
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=4}] run scoreboard players set #vaga mm.v 4
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=5}] run scoreboard players set #vaga mm.v 5
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=6}] run scoreboard players set #vaga mm.v 6
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=7}] run scoreboard players set #vaga mm.v 7
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=8}] run scoreboard players set #vaga mm.v 8
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=9}] run scoreboard players set #vaga mm.v 9
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=10}] run scoreboard players set #vaga mm.v 10
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=11}] run scoreboard players set #vaga mm.v 11
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=12}] run scoreboard players set #vaga mm.v 12
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=13}] run scoreboard players set #vaga mm.v 13
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=14}] run scoreboard players set #vaga mm.v 14
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=15}] run scoreboard players set #vaga mm.v 15
execute if score #vaga mm.v matches 0 unless entity @a[scores={mm.id=16}] run scoreboard players set #vaga mm.v 16
# Lotado: 99 fica sem mapa ate alguem sair
execute if score #vaga mm.v matches 0 run scoreboard players set #vaga mm.v 99
scoreboard players operation @s mm.id = #vaga mm.v
scoreboard players set @s mm.lin -1
scoreboard players set @s mm.gr 0
scoreboard players set @s mm.ar 0
scoreboard players set @s mm.at 0
tag @s remove mm.ok
tag @s remove mm.visto
title @s reset
title @s clear
execute unless score @s mm.zoom matches 1..8 run scoreboard players set @s mm.zoom 2
execute unless score @s mm.bus matches 0..1 run scoreboard players set @s mm.bus 1
execute unless score @s mm.gz matches 0..2 run scoreboard players set @s mm.gz 0
execute unless score @s mm.ver matches 2 run function mapa:tamanho_padrao
execute store result storage mapa:t a.o int 1 run scoreboard players get @s mm.id
function mapa:esconder with storage mapa:t a
