tp @s ~ ~ ~ ~ ~
execute store result score #r mm.v run data get entity @s Rotation[0]
scoreboard players add #r mm.v 180
kill @s
