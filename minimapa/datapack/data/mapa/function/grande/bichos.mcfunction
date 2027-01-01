# 80 e 81 = bolinhas de quem nao tem carinha
$execute as @e[type=#mapa:manso,distance=..$(d),sort=nearest,limit=30] run function mapa:grande/bicho {k:80}
$execute as @e[type=#mapa:hostil,distance=..$(d),sort=nearest,limit=30] run function mapa:grande/bicho {k:81}
