execute store result storage mapa:t a.o int 1 run scoreboard players get @s mm.id
function mapa:dimensao
# Trocou de dimensao ou de zoom: comeca um mapa novo
execute unless score @s mm.dq = @s mm.dim run scoreboard players set @s mm.lin -1
execute unless score @s mm.dq = @s mm.dim run tag @s remove mm.ok
execute unless score @s mm.zq = @s mm.zoom run scoreboard players set @s mm.lin -1
function mapa:avancar
function mapa:avancar
# Com o mapa grande aberto, o minimapa da lugar a legenda
execute if score @s mm.gr matches 1 run return 0
# Envia 4 vezes por segundo, um jogador de cada vez
scoreboard players operation #u mm.v = #t mm.v
scoreboard players operation #u mm.v += @s mm.id
scoreboard players operation #u mm.v %= #5 mm.v
execute if score #u mm.v matches 0 if entity @s[tag=mm.ok] run function mapa:radar
# Com marcacoes ou pings para mirar, a bussola atualiza um tick sim, um nao
scoreboard players operation #u mm.v = #t mm.v
scoreboard players operation #u mm.v %= #2 mm.v
execute if score #u mm.v matches 0 if data storage mapa:marcas l[0] run return 0
execute if score @s mm.bus matches 1 if entity @s[tag=mm.visto] run function mapa:bussola
