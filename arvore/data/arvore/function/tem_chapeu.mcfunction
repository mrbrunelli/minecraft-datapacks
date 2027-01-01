execute if block ~ ~ ~ #arvore:chapeu_nether run return 1
execute if block ~ ~ ~-1 #arvore:chapeu_nether run return 1
execute if block ~ ~ ~1 #arvore:chapeu_nether run return 1
execute if block ~-1 ~ ~ #arvore:chapeu_nether run return 1
execute if block ~-1 ~ ~-1 #arvore:chapeu_nether run return 1
execute if block ~-1 ~ ~1 #arvore:chapeu_nether run return 1
execute if block ~1 ~ ~ #arvore:chapeu_nether run return 1
execute if block ~1 ~ ~-1 #arvore:chapeu_nether run return 1
execute if block ~1 ~ ~1 #arvore:chapeu_nether run return 1
scoreboard players remove #altura arv.n 1
execute if score #altura arv.n matches 1.. positioned ~ ~1 ~ run return run function arvore:tem_chapeu
return fail
