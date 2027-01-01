execute as @e[type=#ping:marca,tag=ping.marca] if score @s ping.id = @a[tag=ping.dono,limit=1] ping.id run kill @s
