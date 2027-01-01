# 1, 2, 4 ou 8 blocos por quadradinho: 33, 66, 132 ou 264 blocos de lado
scoreboard players operation @s mm.zoom *= #2 mm.v
execute if score @s mm.zoom matches 9.. run scoreboard players set @s mm.zoom 1
execute if score @s mm.zoom matches 1 run title @s actionbar {text:"Zoom: 33 x 33 blocos",color:"aqua"}
execute if score @s mm.zoom matches 2 run title @s actionbar {text:"Zoom: 66 x 66 blocos",color:"aqua"}
execute if score @s mm.zoom matches 4 run title @s actionbar {text:"Zoom: 132 x 132 blocos",color:"aqua"}
execute if score @s mm.zoom matches 8 run title @s actionbar {text:"Zoom: 264 x 264 blocos",color:"aqua"}
