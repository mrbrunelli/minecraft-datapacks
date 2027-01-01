execute unless score @s ping.id matches 1.. run function ping:novo_id
tag @a remove ping.dono
tag @s add ping.dono
execute on vehicle run tag @s add ping.veiculo
# 256 passos de meio bloco = 128 blocos de alcance
scoreboard players set #passos ping.t 256
execute at @s anchored eyes positioned ^ ^ ^0.5 run function ping:raio
execute on vehicle run tag @s remove ping.veiculo
tag @s remove ping.dono
