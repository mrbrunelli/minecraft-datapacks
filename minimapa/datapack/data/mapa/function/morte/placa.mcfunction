$execute in $(w) positioned $(x) $(y) $(z) positioned ~ ~0.6 ~ summon minecraft:text_display run function mapa:morte/placa2 with storage mapa:t m
$tellraw @a [{selector:"@s",color:"$(c)"},{text:" morreu em $(x) $(y) $(z)",color:"gray"},{text:" (marcado no mapa)",color:"dark_gray"}]
