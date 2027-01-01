# Ar encostado em caule ou logo abaixo do chapeu
execute unless block ~ ~ ~ #minecraft:replaceable run return fail
execute if block ~ ~1 ~ minecraft:mushroom_stem run return 1
execute if block ~ ~1 ~ #arvore:chapeu_cogumelo if block ~ ~-1 ~ minecraft:mushroom_stem run return 1
return fail
