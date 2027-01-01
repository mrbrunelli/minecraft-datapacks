execute if predicate mapa:agachado run return run function mapa:grande/fechar
function mapa:dimensao
execute store result storage mapa:t a.o int 1 run scoreboard players get @s mm.id
scoreboard players add @s mm.gt 1
function mapa:grande/mudou
execute if score @s mm.gb matches 0.. run function mapa:grande/passo
scoreboard players operation #u mm.v = @s mm.gt
scoreboard players operation #u mm.v %= #4 mm.v
execute if score #u mm.v matches 0 run function mapa:grande/icones
# Refaz de tempos em tempos para mostrar o que acabou de ser explorado
execute if score @s mm.gt matches 200.. run function mapa:grande/vista
