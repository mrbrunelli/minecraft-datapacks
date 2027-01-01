$data remove storage mapa:marcas l[{id:$(id)}]
$tellraw @a [{selector:"@s",color:"aqua"},{text:" apagou ",color:"white"},{text:"$(n)",color:"$(c)",bold:true},{text:" em $(x) $(y) $(z)",color:"gray"}]
