# Interface 2 tem espaco para o mapa grande maior; 3, 4 e automatica, para o menor
scoreboard players set @s mm.gs 0
execute if score @s mm.esq matches 400.. run scoreboard players set @s mm.gs 1
scoreboard players set @s mm.ver 2
