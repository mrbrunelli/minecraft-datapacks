# #x e #z (blocos) viram coluna e linha do minimapa, presas na borda; #fora avisa
scoreboard players operation #x mm.v -= #bx mm.v
scoreboard players operation #x mm.v /= #q mm.v
scoreboard players operation #z mm.v -= #bz mm.v
scoreboard players operation #z mm.v /= #q mm.v
scoreboard players set #fora mm.v 0
execute unless score #x mm.v matches 0..32 run scoreboard players set #fora mm.v 1
execute unless score #z mm.v matches 0..32 run scoreboard players set #fora mm.v 1
execute if score #x mm.v matches ..-1 run scoreboard players set #x mm.v 0
execute if score #x mm.v matches 33.. run scoreboard players set #x mm.v 32
execute if score #z mm.v matches ..-1 run scoreboard players set #z mm.v 0
execute if score #z mm.v matches 33.. run scoreboard players set #z mm.v 32
execute store result storage mapa:t e.c int 1 run scoreboard players get #x mm.v
execute store result storage mapa:t e.r int 1 run scoreboard players get #z mm.v
