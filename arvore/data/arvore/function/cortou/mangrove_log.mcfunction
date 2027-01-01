scoreboard players set @s arv.mangrove 0
# Agachado ou sem machado: quebra so um bloco
execute if predicate arvore:agachado run return 0
execute unless items entity @s weapon.mainhand #minecraft:axes run return 0
# O item recem-caido mostra onde estava o tronco quebrado
execute as @e[type=minecraft:item,distance=..8,nbt={Item:{id:"minecraft:mangrove_log"}}] at @s run function arvore:item/mangrove_log
