function ping:limpar
effect give @s minecraft:glowing 7 0 true
title @a[distance=..160] actionbar [{selector:"@a[tag=ping.dono]",color:"aqua"},{text:" pingou ",color:"white"},{selector:"@s",color:"yellow"}]
execute as @a[distance=..160] at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 0.7 1.6
