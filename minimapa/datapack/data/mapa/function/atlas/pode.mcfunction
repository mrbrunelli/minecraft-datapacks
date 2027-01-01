# So pedacos carregados; os mais longes, so se ainda nao foram vistos
$execute positioned $(x) 64 $(z) if loaded ~1 ~ ~1 if loaded ~62 ~ ~1 if loaded ~1 ~ ~62 if loaded ~62 ~ ~62 if loaded ~32 ~ ~32 run scoreboard players set #ok mm.v 1
$execute if score @s mm.at matches 9.. if data storage mapa:perto d$(d)."$(tx)_$(tz)".ok run scoreboard players set #ok mm.v 0
