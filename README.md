# Datapacks de Minecraft

Três datapacks para Minecraft Java **26.4.1**. Não precisam de mods.

| Datapack | O que faz |
| --- | --- |
| **minimapa** | Minimapa com relevo e bichos, bússola, mapa grande e marcações compartilhadas |
| **arvore** | Com machado e sem agachar, derruba a árvore inteira, cogumelos gigantes e fungos do Nether |
| **ping** | Shift + Ctrl (agachar + correr) marca o lugar para onde você está olhando |

## Vou só entrar no mundo de alguém

Você precisa apenas das texturas do minimapa:

1. Baixe [minimapa-texturas.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/minimapa-texturas.zip).
2. Feche o Minecraft e coloque o zip, **sem extrair**, em `%appdata%\.minecraft\resourcepacks`. Se já houver um com o mesmo nome, substitua.
3. No jogo, ative em **Opções > Pacotes de Recursos**.

Quando o minimapa for atualizado, baixe de novo pelo mesmo link.

## Vou instalar no meu mundo

Com o mundo fechado, coloque na pasta `datapacks` dele, sem extrair:

- [minimapa-datapack.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/minimapa-datapack.zip) (cada jogador também precisa das texturas acima)
- [arvore-datapack.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/arvore-datapack.zip)
- [ping-datapack.zip](https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/ping-datapack.zip)

Para tirar o minimapa, rode antes `/function mapa:remover`.

## Usando o minimapa

Aperte **G** para abrir o menu: mapa grande, zoom, marcações, bússola e posição na tela. Agachar fecha o mapa grande.

Se o mapa aparecer fora do lugar, abra **Posição e tamanho...** no menu e escolha a opção igual à sua escala de interface.

## Para quem vai mexer no código

- `minimapa/gerar.py` gera cores, fontes, texturas e parte das funções. Precisa de Python com Pillow e do Minecraft 26.4.1 instalado. Não edite à mão o que ele gera.
- `empacotar.py` monta os zips em `dist/`.

Projeto de fãs, sem ligação com a Mojang ou a Microsoft.
