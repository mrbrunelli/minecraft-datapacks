execute store result score #d mm.v run data get storage mapa:t ml[0].d
execute if score #d mm.v = #dim mm.v run function mapa:bussola_marca with storage mapa:t ml[0]
data remove storage mapa:t ml[0]
execute if data storage mapa:t ml[0] run function mapa:bussola_marcas
