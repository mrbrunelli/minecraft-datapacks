$data merge entity @s {Tags:["mapa.placa"],billboard:"center",see_through:1b,shadow:1b,view_range:4f,brightness:{sky:15,block:15},text:[{text:"Morte de ",color:"$(c)",bold:true},{selector:"@a[tag=mm.morto,limit=1]",color:"$(c)"}]}
$scoreboard players set @s mm.ma $(id)
