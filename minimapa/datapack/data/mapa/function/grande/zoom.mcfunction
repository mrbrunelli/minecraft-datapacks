# 384, 768 ou 3072 blocos de largura. Com o mapa fechado, so abre
execute unless score @s mm.gr matches 1 run return run function mapa:grande/trocar
scoreboard players add @s mm.gz 1
execute unless score @s mm.gz matches 0..2 run scoreboard players set @s mm.gz 0
scoreboard players operation #gz mm.v = @s mm.gz
execute if score @s mm.gz matches 2 run function mapa:grande/explorado
execute if score @s mm.gz matches 0 run title @s actionbar {text:"Mapa grande: 384 x 192 blocos",color:"aqua"}
execute if score @s mm.gz matches 1 run title @s actionbar {text:"Mapa grande: 768 x 384 blocos",color:"aqua"}
execute if score @s mm.gz matches 2 run title @s actionbar {text:"Mapa grande: 3072 x 1536 blocos",color:"aqua"}
execute if score #gz mm.v matches 2 if score @s mm.gz matches 0 run title @s actionbar {text:"Mapa grande: 384 x 192 blocos (explore mais para liberar o zoom de 3072)",color:"aqua"}
function mapa:grande/vista
