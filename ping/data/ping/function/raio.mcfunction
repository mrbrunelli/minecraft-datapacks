scoreboard players remove #passos ping.t 1
execute positioned ~-0.5 ~-0.5 ~-0.5 as @e[type=!#ping:ignora,tag=!ping.dono,tag=!ping.veiculo,dx=0,dy=0,dz=0,limit=1] at @s run return run function ping:acertou_criatura
execute unless block ~ ~ ~ #ping:atravessa run return run function ping:acertou_bloco
execute if score #passos ping.t matches 1.. positioned ^ ^ ^0.5 run return run function ping:raio
title @a[tag=ping.dono] actionbar {text:"Longe demais para pingar",color:"red"}
