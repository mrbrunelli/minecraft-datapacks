scoreboard players set @s mm.gr 0
title @s reset
title @s clear
execute store result storage mapa:t d.o int 1 run scoreboard players get @s mm.id
function mapa:esconder with storage mapa:t d
execute at @s run playsound minecraft:item.book.page_turn player @s ~ ~ ~ 1 0.8
