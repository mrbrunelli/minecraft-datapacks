scoreboard players set @s mm.gb -1
$execute if score @s mm.gs matches 0 run function mapa:grande/envia_n with storage mapa:g p$(o)
$execute if score @s mm.gs matches 1 run function mapa:grande/envia_d with storage mapa:g p$(o)
