# So depois que o terreno apareceu, para os icones nunca ficarem deslocados
execute if score @s mm.gb matches 0.. if score @s mm.gt matches ..30 run return 0
scoreboard players operation #bx mm.v = @s mm.gx
scoreboard players operation #bx mm.v *= #64 mm.v
scoreboard players operation #bz mm.v = @s mm.gz0
scoreboard players operation #bz mm.v *= #64 mm.v
scoreboard players set #q mm.v 2
execute if score @s mm.gl matches 1 run scoreboard players set #q mm.v 4
execute if score @s mm.gl matches 2 run scoreboard players set #q mm.v 16
data modify storage mapa:t e.s set value "n"
execute if score @s mm.gs matches 1 run data modify storage mapa:t e.s set value "d"
# \ue95f... = largura total: mantem os icones alinhados com o terreno
data modify storage mapa:t p set value [{text:"",font:"mapa:base",color:"white",shadow_color:0}]
# Bichos por baixo de tudo. No zoom mais afastado ficariam todos amontoados no jogador
execute if score @s mm.gl matches 0 run function mapa:grande/bichos {d:215}
execute if score @s mm.gl matches 1 run function mapa:grande/bichos {d:400}
scoreboard players operation #dim mm.v = @s mm.dim
data modify storage mapa:t ml set from storage mapa:marcas l
execute if data storage mapa:t ml[0] run function mapa:grande/marcas
execute as @e[type=minecraft:text_display,tag=ping.texto,distance=0..] run function mapa:grande/fixo {k:2,c:"aqua"}
data modify storage mapa:t lg set value [{text:"agachar: fechar    G: mudar zoom",font:"mapa:leg",color:"gray",shadow_color:0}]
tag @s add mm.eu
execute as @a[tag=!mm.eu,gamemode=!spectator,distance=0..] run function mapa:grande/amigo
tag @s remove mm.eu
execute store result score #g mm.v run data get entity @s Rotation[0] 10
scoreboard players add #g mm.v 112
scoreboard players operation #g mm.v /= #225 mm.v
scoreboard players operation #g mm.v %= #16 mm.v
execute store result storage mapa:t e.k int 1 run scoreboard players add #g mm.v 11
data modify storage mapa:t e.cor set value "white"
execute store result score #x mm.v run data get entity @s Pos[0]
execute store result score #z mm.v run data get entity @s Pos[2]
function mapa:grande/poe
execute if score @s mm.gs matches 0 run data modify storage mapa:t p append value {text:""}
execute if score @s mm.gs matches 1 run data modify storage mapa:t p append value {text:""}
data modify storage mapa:t l set value {}
data modify storage mapa:t l.o set from storage mapa:t a.o
data modify storage mapa:t l.p set from storage mapa:t p
data modify storage mapa:t l.g set from storage mapa:t lg
function mapa:grande/manda with storage mapa:t l
