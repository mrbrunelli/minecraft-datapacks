# Datapacks de Minecraft

Três datapacks para Minecraft Java **26.4.1**. Não precisam de mods.

O objetivo do projeto é ter esses recursos em um **Minecraft Realms**, que não aceita mods nem plugins, mas aceita datapacks. Por isso tudo aqui é feito só com datapacks e um pacote de texturas.

| Datapack | O que faz |
| --- | --- |
| **minimapa** | Minimapa com relevo e bichos, bússola, mapa grande e marcações compartilhadas |
| **arvore** | Com machado e sem agachar, derruba a árvore inteira, cogumelos gigantes e fungos do Nether |
| **ping** | Shift + Ctrl (agachar + correr) marca o lugar para onde você está olhando |

## Como está ficando

**Mapa grande**, com relevo, biomas, profundidade da água, bichos e marcações:

![Mapa grande mostrando floresta, praia e mar, com rostos de bichos, marcações e a posição do jogador](imagens/mapa-grande.png)

**Minimapa** em dois níveis de zoom. Borda verde é bicho pacífico; vermelha, hostil:

![Minimapa com rostos de bichos, pontos cardeais, coordenadas e hora](imagens/minimapa.png)

**Bússola**, com a direção das marcações:

![Bússola com graus, pontos cardeais e ícones de marcações](imagens/bussola.png)

*Imagens montadas fora do jogo com as mesmas texturas e os dados que o servidor envia, em um mundo de demonstração. O fundo azul é só ilustrativo.*

## Vou só entrar no mundo de alguém

Você precisa apenas das texturas do minimapa. Árvore e ping não usam textura nenhuma.

### Jeito fácil (Windows)

1. Baixe o [**InstalarMinimapa.exe**](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/InstalarMinimapa.exe).
2. Feche o Minecraft.
3. Abra o programa e clique em **Instalar**.

![Janela do instalador com o botão Instalar e a mensagem "Pronto! Texturas instaladas e ativadas."](imagens/instalador.png)

Ele baixa as texturas mais recentes, coloca na pasta certa e já ativa no jogo. Seus outros pacotes continuam ativados, e não precisa de administrador.

- **Saiu versão nova?** Abra o mesmo programa e clique em Instalar de novo.
- **Apareceu "O Windows protegeu o computador"?** É porque o programa não tem assinatura digital, que é paga. Se você baixou daqui e quer continuar, clique em **Mais informações > Executar assim mesmo**. O código está aberto em [instalador/Instalador.cs](instalador/Instalador.cs).
- **Usa CurseForge, Prism ou outro launcher?** Clique em **Outra pasta...** e escolha a pasta da sua instância, a que tem `resourcepacks` ou `saves` dentro.
- **Mac ou Linux?** O programa só funciona no Windows. Siga o jeito manual, abaixo.

### Jeito manual

1. Baixe [minimapa-texturas.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/minimapa-texturas.zip).
2. Feche o Minecraft e coloque o zip, **sem extrair**, em `%appdata%\.minecraft\resourcepacks` (no Mac, `~/Library/Application Support/minecraft/resourcepacks`; no Linux, `~/.minecraft/resourcepacks`). Se já houver um com o mesmo nome, substitua.
3. No jogo, ative em **Opções > Pacotes de Recursos**.

## Vou instalar no meu mundo

Com o mundo fechado, coloque na pasta `datapacks` dele, sem extrair:

- [minimapa-datapack.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/minimapa-datapack.zip) (cada jogador também precisa das texturas acima)
- [arvore-datapack.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/arvore-datapack.zip)
- [ping-datapack.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/ping-datapack.zip)

Para tirar o minimapa, rode antes `/function mapa:remover`.

### No Realms

1. Baixe o mundo do Realms e coloque os datapacks na pasta `datapacks` dele, como acima.
2. Abra o mundo no modo um jogador para conferir e saia.
3. Envie o mundo de volta para o Realms.

#### Atualizar depois (Windows)

Com os datapacks já no mundo, o [**AtualizarRealms.exe**](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/AtualizarRealms.exe) faz a troca sozinho:

1. Abra o programa e deixe a janela aberta.
2. No Minecraft, baixe o mundo do Realms. Não precisa fechar o jogo, só não abra o mundo.
3. Espere aparecer **Pronto!** e só então envie o mundo que ele mostrar. Se enviar antes, o Realms continua com a versão antiga.

![Janela do atualizador com a mensagem "Pronto! Pode enviar ao Realms" e o nome do mundo](imagens/atualizador.png)

Se você baixou o mundo há menos de 30 minutos e esqueceu de abrir o programa, abra agora: ele instala do mesmo jeito. Ele troca só os datapacks deste projeto que o mundo já tem e guarda os anteriores em `.minecraft/atualizador-realms-copias`. Suas texturas são trocadas quando você fechar o jogo. Os outros jogadores atualizam as deles com o `InstalarMinimapa.exe`.

O envio **substitui** o mundo online: ninguém deve jogar no Realms entre o download e o envio, senão esse progresso se perde.

## Usando o minimapa

Aperte **G** para abrir o menu: mapa grande, zoom, marcações, bússola e posição na tela. Agachar fecha o mapa grande. Os bichos por perto aparecem nele, menos no zoom mais afastado, em que ficariam amontoados.

### Quando alguém morre

O lugar é marcado sozinho com uma lápide na cor da pessoa, para todos: no minimapa, no mapa grande, na bússola e com uma placa no local. As coordenadas também aparecem no chat.

- A marca some quando a própria pessoa chega a 4 blocos de onde morreu.
- Ficam guardadas as 3 últimas mortes de cada um.
- Para tirar antes, use **Marcações... > Apagar minhas mortes**.
- A marca só aparece na dimensão da morte (mundo normal, Nether ou End).

Se o mapa aparecer fora do lugar, abra **Posição e tamanho...** no menu e escolha a opção igual à sua escala de interface.

## Para quem vai mexer no código

- `minimapa/gerar.py` gera cores, fontes, texturas e parte das funções. Precisa de Python com Pillow e do Minecraft 26.4.1 instalado. Não edite à mão o que ele gera.
- `empacotar.py` monta os zips em `dist/`.
- `instalador/compilar.ps1` gera o `InstalarMinimapa.exe` e o `AtualizarRealms.exe` com o compilador que já vem no Windows.

Projeto de fãs, sem ligação com a Mojang ou a Microsoft.
