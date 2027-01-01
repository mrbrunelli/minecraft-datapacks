scoreboard players set #altura arv.n 20
execute unless function arvore:cogumelo/tem_chapeu run return 0
scoreboard players set #total arv.n 0
scoreboard players set #chapeu arv.n 0
summon minecraft:marker ~ ~ ~ {Tags:["arv.base"]}
function arvore:cogumelo/vizinhos
scoreboard players set #altura arv.n 20
function arvore:cogumelo/subir
kill @e[type=minecraft:marker,tag=arv.base]
