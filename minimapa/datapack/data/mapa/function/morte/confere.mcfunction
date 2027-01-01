# A distancia nao enxerga a dimensao, entao confere as duas coisas
execute store result score #d mm.v run data get storage mapa:t ms[0].d
$execute if score #d mm.v = @s mm.dim positioned $(x) $(y) $(z) if entity @s[distance=..4] run function mapa:morte/achou with storage mapa:t ms[0]
data remove storage mapa:t ms[0]
execute if data storage mapa:t ms[0] run function mapa:morte/confere with storage mapa:t ms[0]
