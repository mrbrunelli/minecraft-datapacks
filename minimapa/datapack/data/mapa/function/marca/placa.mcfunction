$summon minecraft:text_display ~ ~2.2 ~ {Tags:["mapa.placa","mapa.nova"],billboard:"center",see_through:1b,shadow:1b,view_range:4f,brightness:{sky:15,block:15},text:{text:"$(n)",color:"$(c)",bold:true}}
$scoreboard players set @e[type=minecraft:text_display,tag=mapa.nova] mm.ma $(id)
tag @e[type=minecraft:text_display,tag=mapa.nova] remove mapa.nova
