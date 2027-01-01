execute if block ~ ~ ~ #minecraft:leaves[persistent=false] run return 1
execute if block ~ ~ ~-1 #minecraft:leaves[persistent=false] run return 1
execute if block ~ ~ ~1 #minecraft:leaves[persistent=false] run return 1
execute if block ~-1 ~ ~ #minecraft:leaves[persistent=false] run return 1
execute if block ~-1 ~ ~-1 #minecraft:leaves[persistent=false] run return 1
execute if block ~-1 ~ ~1 #minecraft:leaves[persistent=false] run return 1
execute if block ~1 ~ ~ #minecraft:leaves[persistent=false] run return 1
execute if block ~1 ~ ~-1 #minecraft:leaves[persistent=false] run return 1
execute if block ~1 ~ ~1 #minecraft:leaves[persistent=false] run return 1
scoreboard players remove #altura arv.n 1
execute if score #altura arv.n matches 1.. positioned ~ ~1 ~ run return run function arvore:tem_folha
return fail
