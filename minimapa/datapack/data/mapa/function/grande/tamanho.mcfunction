execute store success score @s mm.gs unless score @s mm.gs matches 1
execute if score @s mm.gs matches 0 run title @s actionbar {text:"Mapa grande: tamanho menor",color:"aqua"}
execute if score @s mm.gs matches 1 run title @s actionbar {text:"Mapa grande: tamanho maior",color:"aqua"}
execute if score @s mm.gr matches 1 run return run function mapa:grande/vista
function mapa:grande/trocar
