scoreboard players set @s arv.cogumelo 0
# Agachado ou sem machado: quebra so um bloco
execute if predicate arvore:agachado run return 0
execute unless items entity @s weapon.mainhand #minecraft:axes run return 0
# O caule pode nao soltar item, entao procura o buraco na direcao do olhar
scoreboard players set #passos arv.n 32
execute anchored eyes positioned ^ ^ ^ anchored feet run function arvore:cogumelo/raio
