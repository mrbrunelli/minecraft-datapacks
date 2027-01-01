# Datapacks de Minecraft

Três datapacks para Minecraft Java **26.4.1**. Não precisam de mods.

O objetivo do projeto é ter esses recursos em um **Minecraft Realms**, que não aceita mods nem plugins, mas aceita datapacks. Por isso tudo aqui é feito só com datapacks e um pacote de texturas.

| Datapack | O que faz |
| --- | --- |
| **minimapa** | Minimapa com relevo e bichos, bússola, mapa grande e marcações compartilhadas |
| **arvore** | Com machado e sem agachar, derruba a árvore inteira, cogumelos gigantes e fungos do Nether |
| **ping** | Shift + Ctrl (agachar + correr) marca o lugar para onde você está olhando |

## O que eu preciso fazer?

São dois programas para Windows, e **cada pessoa usa só um**:

| Quem é você | Programa | Quando usar |
| --- | --- | --- |
| **Dono do Realms** | [AtualizarRealms.exe](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/AtualizarRealms.exe) | Sempre que sair versão nova |
| **Amigo que joga no Realms** | [InstalarMinimapa.exe](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/InstalarMinimapa.exe) | Na primeira vez e sempre que sair versão nova |

O dono **não precisa** do InstalarMinimapa: o AtualizarRealms também instala as texturas dele.

### Sou o dono do Realms

1. Peça para todo mundo sair do Realms. O que alguém jogar durante a atualização se perde.
2. Abra o **AtualizarRealms.exe** e deixe a janela aberta.
3. No Minecraft, abra as configurações do Realms, vá em **Cópias do mundo** e clique em **Baixar último**. Não abra esse mundo.
4. Espere a janela do programa mostrar **Pronto! Pode enviar ao Realms**. Antes disso, não envie.
5. De volta ao Realms, clique em **Carregar mundo** e escolha o que se chama **ATUALIZADO**, com a data e a hora do download. Só existe um com esse nome: os anteriores viram **ANTIGO**.
6. Quando o envio terminar, **feche o Minecraft** e espere o programa mostrar **Suas texturas estão em dia**.
7. Abra o Minecraft, entre no Realms e avise seus amigos para atualizarem as texturas.

![Janela do atualizador com a mensagem "Pronto! Pode enviar ao Realms" e o nome do mundo a escolher](imagens/atualizador.png)

**O mapa continua igual ao de antes?** O mundo enviado provavelmente não passou pelo programa. Refaça desde o passo 1.

O programa troca só os datapacks deste projeto que o mundo já tem, muda o nome do mundo baixado e guarda os datapacks anteriores em `.minecraft/atualizador-realms-copias`. Se esquecer de abri-lo antes de baixar, abra em até 30 minutos: ele instala do mesmo jeito. **É a primeira vez, e o mundo ainda não tem os datapacks?** Comece por [Primeira instalação](#primeira-instalação).

### Sou amigo e só vou jogar

1. Feche o Minecraft.
2. Abra o **InstalarMinimapa.exe** e clique em **Instalar**.
3. Abra o Minecraft e entre no Realms.

![Janela do instalador com o botão Instalar e a mensagem "Pronto! Texturas instaladas e ativadas."](imagens/instalador.png)

Não precisa baixar mundo nem mexer em pastas. Seus outros pacotes de texturas continuam ativados.

### Dúvidas

- **Apareceu "O Windows protegeu o computador"?** É porque os programas não têm assinatura digital, que é paga. Se você baixou daqui e quer continuar, clique em **Mais informações > Executar assim mesmo**. O código está aberto na pasta [instalador](instalador).
- **Usa CurseForge, Prism ou outro launcher?** Clique em **Outra pasta...** e escolha a pasta da sua instância, a que tem `resourcepacks` ou `saves` dentro.
- **Mac ou Linux?** Os programas só funcionam no Windows. Siga o jeito manual, abaixo.

### Texturas pelo jeito manual

1. Baixe [minimapa-texturas.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/minimapa-texturas.zip).
2. Feche o Minecraft e coloque o zip, **sem extrair**, em `%appdata%\.minecraft\resourcepacks` (no Mac, `~/Library/Application Support/minecraft/resourcepacks`; no Linux, `~/.minecraft/resourcepacks`). Se já houver um com o mesmo nome, substitua.
3. No jogo, ative em **Opções > Pacotes de Recursos**.

## Primeira instalação

Com o mundo fechado, coloque na pasta `datapacks` dele, sem extrair:

- [minimapa-datapack.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/minimapa-datapack.zip) (cada jogador também precisa das texturas)
- [arvore-datapack.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/arvore-datapack.zip)
- [ping-datapack.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/ping-datapack.zip)

No Realms, faça isso uma vez no mundo baixado: **Baixar último**, coloque os zips, abra o mundo no modo um jogador para conferir, saia e use **Carregar mundo**. Ninguém deve jogar nesse meio-tempo. Depois disso, as atualizações são com o AtualizarRealms.

Para tirar o minimapa, rode antes `/function mapa:remover`.

## Como está ficando

**Mapa grande**, com relevo, biomas, profundidade da água, bichos e marcações:

![Mapa grande mostrando floresta, praia e mar, com rostos de bichos, marcações e a posição do jogador](imagens/mapa-grande.png)

**Minimapa** em dois níveis de zoom. Borda verde é bicho pacífico; vermelha, hostil:

![Minimapa com rostos de bichos, pontos cardeais, coordenadas e hora](imagens/minimapa.png)

**Bússola**, com a direção das marcações:

![Bússola com graus, pontos cardeais e ícones de marcações](imagens/bussola.png)

*Imagens montadas fora do jogo com as mesmas texturas e os dados que o servidor envia, em um mundo de demonstração. O fundo azul é só ilustrativo.*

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
