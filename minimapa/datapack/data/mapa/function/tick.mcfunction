scoreboard players enable @a mapa
execute as @a unless score @s mm.id matches 1.. run function mapa:entrar
execute as @a[scores={mm.saiu=1..}] run function mapa:entrar
execute as @a[scores={mapa=1..}] at @s run function mapa:comando
execute as @a[scores={mm.morte=1..}] run function mapa:morte/nova
execute store result score #t mm.v run time query gametime
execute as @a[tag=mm.on,gamemode=!spectator,scores={mm.id=1..16}] at @s run function mapa:jogador
execute as @a[scores={mm.gr=1,mm.id=1..16}] at @s run function mapa:grande/tick
# Desenha o atlas aos poucos: tres fileiras por tick, somando todos os jogadores
execute as @r[gamemode=!spectator,scores={mm.id=1..16}] at @s run function mapa:atlas/um
execute as @r[gamemode=!spectator,scores={mm.id=1..16}] at @s run function mapa:atlas/um
execute as @r[gamemode=!spectator,scores={mm.id=1..16}] at @s run function mapa:atlas/um
scoreboard players operation #s mm.v = #t mm.v
scoreboard players operation #s mm.v %= #40 mm.v
execute if score #s mm.v matches 7 as @e[type=minecraft:text_display,tag=mapa.placa] run function mapa:marca/confere
# @e so enxerga quem esta vivo: a marca espera o dono renascer e voltar
execute if score #s mm.v matches 3 as @e[type=minecraft:player,scores={mm.pid=1..}] at @s run function mapa:morte/voltou
execute if score #s mm.v matches 23 as @e[type=minecraft:player,scores={mm.pid=1..}] at @s run function mapa:morte/voltou
execute if score #s mm.v matches 9 as @a[scores={mm.id=99}] run function mapa:entrar
