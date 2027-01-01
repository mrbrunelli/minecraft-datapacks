execute store success score @s mm.bus unless score @s mm.bus matches 1
execute store result storage mapa:t d.o int 1 run scoreboard players get @s mm.id
execute if score @s mm.bus matches 0 run function mapa:esconder with storage mapa:t d
execute if score @s mm.bus matches 0 run title @s actionbar {text:"Bussola desligada",color:"gray"}
execute if score @s mm.bus matches 1 run title @s actionbar {text:"Bussola ligada",color:"aqua"}
