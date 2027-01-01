# Enquanto desenha, espera terminar
execute if score @s mm.gb matches 0.. if score @s mm.gd = @s mm.dim run return 0
function mapa:grande/canto
execute if score #x mm.v = @s mm.gx if score #z mm.v = @s mm.gz0 if score @s mm.gd = @s mm.dim run return 0
function mapa:grande/vista
