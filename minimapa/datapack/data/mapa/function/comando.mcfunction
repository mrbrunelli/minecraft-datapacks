# 1 = liga/desliga, 2..1000 = posicao, 1001/1002 = empurra, 1003 = botoes de posicao, 1010.. = menu
scoreboard players operation #c mm.v = @s mapa
scoreboard players set @s mapa 0
execute unless score @s mm.id matches 1..16 run return run tellraw @s {text:"O mapa esta lotado: 16 jogadores ja estao usando.",color:"red"}
# Com o mapa grande aberto, o botao de zoom muda o zoom dele
execute if score #c mm.v matches 1010 if score @s mm.gr matches 1 run return run function mapa:grande/zoom
# Os botoes do minimapa e da bussola fecham o mapa grande, senao nada mudaria na tela
execute if score #c mm.v matches 1..1003 if score @s mm.gr matches 1 run function mapa:grande/fechar
execute if score #c mm.v matches 1012 if score @s mm.gr matches 1 run function mapa:grande/fechar
# Zoom e bussola com o minimapa desligado: liga antes
execute if score #c mm.v matches 1010 unless entity @s[tag=mm.on] run function mapa:ligar
execute if score #c mm.v matches 1012 unless entity @s[tag=mm.on] run scoreboard players set @s mm.bus 0
execute if score #c mm.v matches 1012 unless entity @s[tag=mm.on] run function mapa:ligar
execute if score #c mm.v matches 1003 run return run function mapa:menu
execute if score #c mm.v matches 1010 run return run function mapa:zoom
execute if score #c mm.v matches 1011 run return run function mapa:grande/trocar
execute if score #c mm.v matches 1012 run return run function mapa:bussola_trocar
execute if score #c mm.v matches 1013 run return run function mapa:grande/zoom
execute if score #c mm.v matches 1014 run return run function mapa:grande/tamanho
execute if score #c mm.v matches 1021..1028 run return run function mapa:marca/nova
execute if score #c mm.v matches 1030 run return run function mapa:marca/apagar
execute if score #c mm.v matches 1031 run return run function mapa:morte/apagar_minhas
execute if score #c mm.v matches 1003.. run return 0
execute unless score @s mm.esq matches 2..1000 run tag @s add mm.novo
execute if entity @s[tag=mm.novo] run scoreboard players set @s mm.esq 473
execute if score #c mm.v matches 1 if entity @s[tag=mm.on] run return run function mapa:desligar
execute if score #c mm.v matches 2..1000 run scoreboard players operation @s mm.esq = #c mm.v
execute if score #c mm.v matches 1001 run scoreboard players add @s mm.esq 10
execute if score #c mm.v matches 1002 run scoreboard players remove @s mm.esq 10
execute if score @s mm.esq matches ..1 run scoreboard players set @s mm.esq 2
execute if score @s mm.esq matches 1001.. run scoreboard players set @s mm.esq 1000
execute if score #c mm.v matches 2..1000 run function mapa:tamanho_padrao
execute if entity @s[tag=mm.novo] run function mapa:tamanho_padrao
execute if entity @s[tag=mm.novo] run function mapa:menu
tag @s remove mm.novo
execute if score #c mm.v matches 2.. run title @s actionbar [{text:"Posicao do minimapa: ",color:"aqua"},{score:{name:"@s",objective:"mm.esq"},color:"white"}]
execute if score #c mm.v matches 1 run title @s actionbar {text:"Minimapa ligado",color:"aqua"}
execute unless entity @s[tag=mm.on] run function mapa:ligar
