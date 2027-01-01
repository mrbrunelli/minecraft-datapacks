execute store result score #d mm.v run data get storage mapa:t ml[0].d
execute store result score #x mm.v run data get storage mapa:t ml[0].x
execute store result score #z mm.v run data get storage mapa:t ml[0].z
scoreboard players operation #x mm.v -= #px mm.v
scoreboard players operation #z mm.v -= #pz mm.v
scoreboard players set #n mm.v -1
execute if score #x mm.v matches ..-1 run scoreboard players operation #x mm.v *= #n mm.v
execute if score #z mm.v matches ..-1 run scoreboard players operation #z mm.v *= #n mm.v
scoreboard players operation #x mm.v += #z mm.v
execute if score #d mm.v = #dim mm.v if score #x mm.v < #melhor mm.v run data modify storage mapa:t m set from storage mapa:t ml[0]
execute if score #d mm.v = #dim mm.v run scoreboard players operation #melhor mm.v < #x mm.v
data remove storage mapa:t ml[0]
execute if data storage mapa:t ml[0] run function mapa:marca/perto
