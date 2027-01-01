execute store result score #d mm.v run data get storage mapa:t ml[0].d
execute store result score #x mm.v run data get storage mapa:t ml[0].x
execute store result score #z mm.v run data get storage mapa:t ml[0].z
execute if score #d mm.v = #dim mm.v run function mapa:marca/mini2
data remove storage mapa:t ml[0]
execute if data storage mapa:t ml[0] run function mapa:marca/mini
