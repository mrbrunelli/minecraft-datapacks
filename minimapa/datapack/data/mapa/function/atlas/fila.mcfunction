# O desenho detalhado ocupa espaco: guarda so os 600 pedacos mais recentes
$execute if data storage mapa:perto d$(d)."$(tx)_$(tz)".ok run return 0
$data modify storage mapa:perto d$(d)."$(tx)_$(tz)".ok set value 1b
$data modify storage mapa:perto f append value {d:$(d),t:"$(tx)_$(tz)"}
execute store result score #n mm.v run data get storage mapa:perto f
execute if score #n mm.v matches 601.. run function mapa:atlas/esquece with storage mapa:perto f[0]
execute if score #n mm.v matches 601.. run data remove storage mapa:perto f[0]
