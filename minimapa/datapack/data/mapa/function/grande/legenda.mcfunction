tag @s add mm.leg
$data modify storage mapa:t lg append value {text:"    ",color:"$(cor)"}
$data modify storage mapa:t lg append value {selector:"@a[tag=mm.leg,limit=1]",color:"$(cor)"}
data modify storage mapa:t lg[-1] merge value {}
tag @s remove mm.leg
