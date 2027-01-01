tag @s remove mm.on
execute store result storage mapa:t d.o int 1 run scoreboard players get @s mm.id
function mapa:esconder with storage mapa:t d
title @s actionbar {text:"Minimapa desligado",color:"gray"}
