execute store result score #idade arv.n run data get entity @s Age
execute unless score #idade arv.n matches ..3 run return 0
scoreboard players set #altura arv.n 40
execute align xyz positioned ~0.5 ~0.5 ~0.5 unless function arvore:tem_folha run return 0
scoreboard players set #total arv.n 0
execute align xyz positioned ~0.5 ~0.5 ~0.5 run function arvore:vizinhos/mangrove_log
