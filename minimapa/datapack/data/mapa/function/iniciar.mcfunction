scoreboard objectives add mm.tipo dummy
scoreboard objectives add mm.v dummy
scoreboard objectives add mm.id dummy
scoreboard objectives add mm.lin dummy
scoreboard objectives add mm.x dummy
scoreboard objectives add mm.z dummy
scoreboard objectives add mm.bx dummy
scoreboard objectives add mm.bz dummy
scoreboard objectives add mm.cav dummy
scoreboard objectives add mm.esq dummy
scoreboard objectives add mm.zoom dummy
scoreboard objectives add mm.zq dummy
scoreboard objectives add mm.zb dummy
scoreboard objectives add mm.dim dummy
scoreboard objectives add mm.dq dummy
scoreboard objectives add mm.bus dummy
scoreboard objectives add mm.gr dummy
scoreboard objectives add mm.gz dummy
scoreboard objectives add mm.gs dummy
scoreboard objectives add mm.gb dummy
scoreboard objectives add mm.gx dummy
scoreboard objectives add mm.gz0 dummy
scoreboard objectives add mm.gd dummy
scoreboard objectives add mm.gl dummy
scoreboard objectives add mm.gt dummy
scoreboard objectives add mm.at dummy
scoreboard objectives add mm.ar dummy
scoreboard objectives add mm.tx dummy
scoreboard objectives add mm.tz dummy
scoreboard objectives add mm.td dummy
scoreboard objectives add mm.ma dummy
scoreboard objectives add mm.ver dummy
scoreboard objectives add mm.pid dummy
scoreboard objectives add mm.morte deathCount
scoreboard objectives add mapa trigger
scoreboard objectives add mm.saiu minecraft.custom:minecraft.leave_game
scoreboard players set #2 mm.v 2
scoreboard players set #4 mm.v 4
scoreboard players set #5 mm.v 5
scoreboard players set #8 mm.v 8
scoreboard players set #10 mm.v 10
scoreboard players set #16 mm.v 16
scoreboard players set #24 mm.v 24
scoreboard players set #32 mm.v 32
scoreboard players set #40 mm.v 40
scoreboard players set #60 mm.v 60
scoreboard players set #64 mm.v 64
scoreboard players set #225 mm.v 225
scoreboard players set #360 mm.v 360
scoreboard players set #1000 mm.v 1000
scoreboard players set #24000 mm.v 24000
function mapa:tabelas
execute unless data storage mapa:marcas l run data modify storage mapa:marcas l set value []
scoreboard players set @a mm.lin -1
tag @a remove mm.ok
tag @a remove mm.visto
execute as @a[scores={mm.id=1..}] unless score @s mm.ver matches 2 run function mapa:tamanho_padrao
execute as @a[scores={mm.gr=1}] run function mapa:grande/fechar
