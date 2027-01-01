# Botao: esquece as minhas mortes
data modify storage mapa:t ms set value []
execute if score @s mm.pid matches 1.. store result storage mapa:t h.p int 1 run scoreboard players get @s mm.pid
execute if score @s mm.pid matches 1.. run function mapa:morte/apagar_minhas2 with storage mapa:t h
execute unless data storage mapa:t ms[0] run return run title @s actionbar {text:"Voce nao tem mortes marcadas",color:"gray"}
execute as @e[type=minecraft:text_display,tag=mapa.placa] run function mapa:marca/confere
title @s actionbar {text:"Suas mortes sairam do mapa",color:"aqua"}
