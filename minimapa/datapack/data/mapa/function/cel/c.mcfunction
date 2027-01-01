execute unless loaded ~ ~ ~ run return run data modify storage mapa:t v set value ""
execute if block ~ ~ ~ #mapa:agua run return run function mapa:cor/2/mar
execute unless block ~ ~ ~ #mapa:passa if block ~ ~1 ~ #mapa:passa run return run function mapa:cor/4/topo
execute unless block ~ ~ ~ #mapa:passa run return run data modify storage mapa:t v set value ""
execute if block ~ ~-1 ~ #mapa:agua positioned ~ ~-1 ~ run return run function mapa:cor/1/mar
execute if block ~ ~-1 ~ minecraft:lava positioned ~ ~-1 ~ run return run function mapa:cor/3/raiz
execute unless block ~ ~-1 ~ #mapa:passa positioned ~ ~-1 ~ run return run function mapa:cor/2/raiz
execute if block ~ ~-2 ~ #mapa:agua positioned ~ ~-2 ~ run return run function mapa:cor/1/mar
execute if block ~ ~-2 ~ minecraft:lava positioned ~ ~-2 ~ run return run function mapa:cor/3/raiz
execute unless block ~ ~-2 ~ #mapa:passa positioned ~ ~-2 ~ run return run function mapa:cor/1/raiz
execute if block ~ ~-3 ~ #mapa:agua positioned ~ ~-3 ~ run return run function mapa:cor/1/mar
execute if block ~ ~-3 ~ minecraft:lava positioned ~ ~-3 ~ run return run function mapa:cor/3/raiz
execute unless block ~ ~-3 ~ #mapa:passa positioned ~ ~-3 ~ run return run function mapa:cor/1/raiz
execute if block ~ ~-4 ~ #mapa:agua positioned ~ ~-4 ~ run return run function mapa:cor/1/mar
execute if block ~ ~-4 ~ minecraft:lava positioned ~ ~-4 ~ run return run function mapa:cor/3/raiz
execute unless block ~ ~-4 ~ #mapa:passa positioned ~ ~-4 ~ run return run function mapa:cor/0/raiz
execute if block ~ ~-5 ~ #mapa:agua positioned ~ ~-5 ~ run return run function mapa:cor/1/mar
execute if block ~ ~-5 ~ minecraft:lava positioned ~ ~-5 ~ run return run function mapa:cor/3/raiz
execute unless block ~ ~-5 ~ #mapa:passa positioned ~ ~-5 ~ run return run function mapa:cor/0/raiz
data modify storage mapa:t v set value ""
