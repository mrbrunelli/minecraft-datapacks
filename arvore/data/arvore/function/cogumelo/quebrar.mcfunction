# Nao avanca para a planta vizinha
execute positioned ~-4 ~-45 ~-4 unless entity @e[type=minecraft:marker,tag=arv.base,dx=7,dy=90,dz=7] run return 0
execute if score #chapeu arv.n matches 400.. run return 0
scoreboard players add #chapeu arv.n 1
# Respeita toque suave
loot spawn ~ ~ ~ mine ~ ~ ~ mainhand
setblock ~ ~ ~ minecraft:air
function arvore:cogumelo/espalhar
