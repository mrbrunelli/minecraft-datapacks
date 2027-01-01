# Se o jogador se afastou no meio do pedaco, larga e escolhe outro
$execute positioned $(x) $(y) $(z) unless loaded ~ ~ ~ run return run scoreboard players set @s mm.ar -1
$execute positioned $(x) $(y) $(z) unless loaded ~62 ~ ~ run return run scoreboard players set @s mm.ar -1
$execute positioned $(x) $(y) $(z) run function mapa:atlas/le$(m)
function mapa:atlas/junta with storage mapa:t w
# Uma fileira sim, uma nao, vai tambem para o atlas permanente
scoreboard players operation #r mm.v = @s mm.ar
scoreboard players operation #r mm.v %= #2 mm.v
execute if score #r mm.v matches 1 run return 0
scoreboard players operation #r mm.v = @s mm.ar
execute store result storage mapa:t w.r4 int 1 run scoreboard players operation #r mm.v /= #2 mm.v
function mapa:atlas/junta4 with storage mapa:t w
