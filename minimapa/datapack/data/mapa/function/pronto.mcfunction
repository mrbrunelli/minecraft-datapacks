# Mapa inteiro desenhado: troca tudo de uma vez
scoreboard players operation @s mm.bx = @s mm.x
scoreboard players operation @s mm.bz = @s mm.z
scoreboard players operation @s mm.zb = @s mm.zq
$data modify storage mapa:b p$(o).v set from storage mapa:b p$(o).n
tag @s add mm.ok
