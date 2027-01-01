execute align xyz positioned ~0.5 ~0.5 ~0.5 if function arvore:cogumelo/encostado run return run function arvore:cogumelo/derrubar
scoreboard players remove #passos arv.n 1
execute unless block ~ ~ ~ #minecraft:replaceable run return 0
execute if score #passos arv.n matches 1.. positioned ^ ^ ^0.2 run function arvore:cogumelo/raio
