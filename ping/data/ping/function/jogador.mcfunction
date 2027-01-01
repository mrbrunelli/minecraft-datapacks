execute if score @s ping.cd matches 1.. run scoreboard players remove @s ping.cd 1
execute unless predicate ping:teclas run tag @s remove ping.segurando
execute unless predicate ping:teclas run return 0
# So conta uma vez por aperto
execute if entity @s[tag=ping.segurando] run return 0
tag @s add ping.segurando
execute if score @s ping.cd matches 1.. run return 0
scoreboard players set @s ping.cd 10
function ping:pingar
