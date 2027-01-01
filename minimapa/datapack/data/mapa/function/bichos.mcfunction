$execute as @e[type=#mapa:manso,distance=..$(d),sort=nearest,limit=15] run function mapa:ponto {t:"m"}
$execute as @e[type=#mapa:hostil,distance=..$(d),sort=nearest,limit=15] run function mapa:ponto {t:"h"}
