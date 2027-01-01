# Sobe pelo lugar do tronco, que ja virou ar, ate encostar no chapeu
function arvore:cogumelo/espalhar
scoreboard players remove #altura arv.n 1
execute if score #altura arv.n matches 1.. positioned ~ ~1 ~ run function arvore:cogumelo/subir
