execute if score @s mm.gr matches 1 run return run function mapa:grande/fechar
execute unless score @s mm.id matches 1..16 run return 0
scoreboard players set @s mm.gr 1
execute if score @s mm.gz matches 2 run function mapa:grande/explorado
function mapa:grande/vista
title @s times 0 1000000 0
playsound minecraft:item.book.page_turn player @s ~ ~ ~ 1 1
