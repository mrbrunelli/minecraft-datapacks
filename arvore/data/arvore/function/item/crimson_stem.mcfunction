execute store result score #idade arv.n run data get entity @s Age
execute unless score #idade arv.n matches ..3 run return 0
scoreboard players set #altura arv.n 40
execute align xyz positioned ~0.5 ~0.5 ~0.5 unless function arvore:tem_chapeu run return 0
scoreboard players set #total arv.n 0
scoreboard players set #chapeu arv.n 0
# A marca guarda o centro do tronco: o chapeu so cai perto dela
execute align xyz positioned ~0.5 ~0.5 ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["arv.base"]}
execute align xyz positioned ~0.5 ~0.5 ~0.5 run function arvore:vizinhos/crimson_stem
# O chapeu do Nether nao some sozinho como as folhas
scoreboard players set #altura arv.n 40
execute at @e[type=minecraft:marker,tag=arv.base] run function arvore:chapeu/subir
kill @e[type=minecraft:marker,tag=arv.base]
