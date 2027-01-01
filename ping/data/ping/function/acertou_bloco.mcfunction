function ping:limpar
execute align xyz run summon minecraft:block_display ~ ~ ~ {Tags:["ping.marca","ping.nova"],Glowing:1b,glow_color_override:5636095,view_range:4f,brightness:{sky:15,block:15},block_state:"minecraft:light_blue_stained_glass",transformation:{translation:[-0.01f,-0.01f,-0.01f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.02f,1.02f,1.02f]}}
execute align xyz run summon minecraft:text_display ~0.5 ~1.3 ~0.5 {Tags:["ping.marca","ping.nova","ping.texto"],billboard:"center",see_through:1b,view_range:4f,brightness:{sky:15,block:15},text:{selector:"@a[tag=ping.dono]",color:"aqua",bold:true}}
# Texto maior quando o ponto esta longe
execute if score #passos ping.t matches 129..207 as @e[type=minecraft:text_display,tag=ping.nova] run data merge entity @s {transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2.5f,2.5f,2.5f]}}
execute if score #passos ping.t matches ..128 as @e[type=minecraft:text_display,tag=ping.nova] run data merge entity @s {transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[5f,5f,5f]}}
scoreboard players set @e[type=#ping:marca,tag=ping.nova] ping.t 140
scoreboard players operation @e[type=#ping:marca,tag=ping.nova] ping.id = @s ping.id
tag @e[type=#ping:marca,tag=ping.nova] remove ping.nova
title @a[distance=..160] actionbar [{selector:"@s",color:"aqua"},{text:" marcou um lugar",color:"white"}]
execute as @a[distance=..160] at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 0.7 1.6
