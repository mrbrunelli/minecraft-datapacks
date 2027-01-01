scoreboard players set @s mm.lin 0
scoreboard players operation @s mm.zq = @s mm.zoom
scoreboard players operation @s mm.dq = @s mm.dim
# Canto do mapa: 16 celulas antes do jogador, alinhado ao zoom
scoreboard players operation #r mm.v = @s mm.zq
scoreboard players operation #r mm.v *= #16 mm.v
execute store result score @s mm.x run data get entity @s Pos[0]
execute store result score @s mm.z run data get entity @s Pos[2]
scoreboard players operation @s mm.x /= @s mm.zq
scoreboard players operation @s mm.x *= @s mm.zq
scoreboard players operation @s mm.x -= #r mm.v
scoreboard players operation @s mm.z /= @s mm.zq
scoreboard players operation @s mm.z *= @s mm.zq
scoreboard players operation @s mm.z -= #r mm.v
scoreboard players set @s mm.cav 0
execute unless predicate mapa:ve_ceu positioned over motion_blocking_no_leaves unless entity @s[distance=..6] run scoreboard players set @s mm.cav 1
