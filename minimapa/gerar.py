"""Gera as partes repetitivas do minimapa (cores, fontes, icones e funcoes longas).

Uso:  python gerar.py            (le as texturas do Minecraft instalado)
Os arquivos escritos a mao em datapack/ nao sao tocados; so os que este script gera.
Precisa do Pillow.
"""
import io, json, os, pathlib, re, shutil, sys, zipfile
from PIL import Image, ImageDraw

VERSAO = '26.4.1'
AQUI = pathlib.Path(__file__).resolve().parent
JAR = pathlib.Path(os.environ['APPDATA']) / f'.minecraft/versions/{VERSAO}/{VERSAO}.jar'
Z = zipfile.ZipFile(JAR)
NOMES = set(Z.namelist())
DP = AQUI / 'datapack/data/mapa'
FN = DP / 'function'
RP = AQUI / 'resourcepack/assets/mapa'

def func(nome, linhas):
    p = FN / (nome + '.mcfunction')
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text('\n'.join(linhas) + '\n', 'utf8', newline='\n')

def dump(p, d):
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(d, ensure_ascii=False, separators=(',', ':')) + '\n', 'utf8', newline='\n')

def limpa(*pastas):
    for p in pastas:
        if p.exists():
            shutil.rmtree(p)

def img(n):
    return Image.open(io.BytesIO(Z.read(f'assets/minecraft/textures/{n}.png'))).convert('RGBA')

def txt(v):  # string dentro de NBT
    return json.dumps(v, ensure_ascii=False)

def sp(n):   # espaco de n pixels (mapa:espaco)
    return chr(0xE900 + n) if n >= 0 else chr(0xE500 - n)

NUL = '\0'
MENOS = '\ue0ff'   # encosta uma celula na outra
VOLTA = '\ue0fe'   # volta ao comeco da linha

# ---------------------------------------------------------------- cores
def lab(c):
    r = [(x / 255) for x in c]
    r = [x / 12.92 if x <= .04045 else ((x + .055) / 1.055) ** 2.4 for x in r]
    x = (.4124 * r[0] + .3576 * r[1] + .1805 * r[2]) / .9505
    y = .2126 * r[0] + .7152 * r[1] + .0722 * r[2]
    z = (.0193 * r[0] + .1192 * r[1] + .9505 * r[2]) / 1.089
    f = lambda t: t ** (1 / 3) if t > .008856 else 7.787 * t + 16 / 116
    return 116 * f(y) - 16, 500 * (f(x) - f(y)), 200 * (f(y) - f(z))

def dist(a, b):
    return sum((x - y) ** 2 for x, y in zip(a, b)) ** .5

def media(i):
    p = [q for q in i.get_flattened_data() if q[3] > 40]
    return tuple(sum(q[k] for q in p) / len(p) for k in range(3)) if p else None

def tinta(c, t):
    return tuple(a * b / 255 for a, b in zip(c, t))

def hexa(s):
    return tuple(int(s[i:i + 2], 16) for i in (1, 3, 5))

def jj(n):
    return json.loads(Z.read(n))

def modelo(n):
    n = n.split(':')[-1]
    t = {}
    while n and f'assets/minecraft/models/{n}.json' in NOMES:
        m = jj(f'assets/minecraft/models/{n}.json')
        for k, v in m.get('textures', {}).items():
            t.setdefault(k, v['sprite'] if isinstance(v, dict) else v)
        n = m.get('parent', '').split(':')[-1]
    return t

def primeiro_modelo(b):
    d = jj(f'assets/minecraft/blockstates/{b}.json')
    if 'variants' in d:
        ks = list(d['variants'])
        k = next((k for k in ks if 'axis=y' in k), None) or next((k for k in ks if 'snowy=false' in k), ks[0])
        v = d['variants'][k]
    else:
        v = d['multipart'][0]['apply']
    return (v[0] if isinstance(v, list) else v)['model']

ORDEM = 'top up end all cross texture wool crop plant pattern flowerbed side particle'.split()
def cor_bloco(b):
    try:
        t = modelo(primeiro_modelo(b))
    except (KeyError, StopIteration, IndexError):
        return None
    for k in ORDEM + list(t):
        v = t.get(k)
        while isinstance(v, str) and v.startswith('#'):
            v = t.get(v[1:])
        if v:
            n = v.split(':')[-1]
            if f'assets/minecraft/textures/{n}.png' in NOMES:
                return media(img(n))
    return None

blocos = sorted(n.split('/')[-1][:-5] for n in NOMES if n.startswith('assets/minecraft/blockstates/') and n.endswith('.json'))
AGUA = {x.split(':')[1] for x in json.loads((DP / 'tags/block/agua.json').read_text('utf8'))['values']}
RELVA = ['grass_block', 'short_grass', 'tall_grass', 'fern', 'large_fern', 'bush', 'sugar_cane']
FOLHA = ['oak_leaves', 'jungle_leaves', 'acacia_leaves', 'dark_oak_leaves', 'mangrove_leaves', 'vine']
FIXA = {'birch_leaves': '#80a755', 'spruce_leaves': '#619961'}
IGNORA = AGUA | set(RELVA) | set(FOLHA) | {'air', 'cave_air', 'void_air', 'barrier', 'light', 'structure_void', 'moving_piston', 'item_frame', 'glow_item_frame'}
ESPECIAL = {'lava': 'block/lava_still', 'fire': 'block/fire_0'}

cor = {}
for b in blocos:
    if b in IGNORA:
        continue
    c = media(img(ESPECIAL[b])) if b in ESPECIAL else cor_bloco(b)
    if c and b in FIXA:
        c = tinta(c, hexa(FIXA[b]))
    if c:
        cor[b] = c

# junta os blocos de cor parecida ate caber em MAXC cores
MAXC = 178
COMUNS = ('stone dirt sand coarse_dirt podzol gravel snow snow_block birch_leaves spruce_leaves cherry_leaves pale_oak_leaves azalea_leaves '
          'oak_log oak_planks spruce_planks birch_planks cobblestone dirt_path farmland wheat netherrack crimson_nylium warped_nylium '
          'nether_wart_block soul_sand basalt blackstone lava magma_block deepslate andesite diorite granite tuff clay ice packed_ice '
          'moss_block mud red_sand terracotta orange_terracotta sandstone end_stone mycelium leaf_litter').split()
ordem = [b for b in COMUNS if b in cor] + [b for b in cor if b not in COMUNS]
labs = {b: lab(c) for b, c in cor.items()}
lim = 2.0
while True:
    grupos = []
    for b in ordem:
        g = min(grupos, key=lambda g: dist(g[0], labs[b]), default=None)
        if g and dist(g[0], labs[b]) < lim:
            g[1].append(b)
        else:
            grupos.append((labs[b], [b]))
    if len(grupos) <= MAXC:
        break
    lim += .1
blocos_cor = [(tuple(sum(cor[b][k] for b in g) / len(g) for k in range(3)) if g[0] not in COMUNS else cor[g[0]], g) for _, g in grupos]

# biomas
mapa_cor = {k: img('colormap/' + k).convert('RGB') for k in ('grass', 'foliage')}
def colormap(k, t, d):
    t = min(1, max(0, t)); d = min(1, max(0, d)) * t
    return mapa_cor[k].getpixel((int((1 - t) * 255), int((1 - d) * 255)))
biomas = {'relva': {}, 'folha': {}, 'mar': {}}
for n in sorted(NOMES):
    m = re.fullmatch(r'data/minecraft/worldgen/biome/(\w+)\.json', n)
    if not m:
        continue
    d = jj(n); e = d.get('effects', {}); b = m[1]
    g = hexa(e['grass_color']) if 'grass_color' in e else colormap('grass', d['temperature'], d['downfall'])
    if e.get('grass_color_modifier') == 'swamp':
        g = hexa('#6a7039')
    if e.get('grass_color_modifier') == 'dark_forest':
        g = tuple((a + c) / 2 for a, c in zip(g, hexa('#28340a')))
    f = hexa(e['foliage_color']) if 'foliage_color' in e else colormap('foliage', d['temperature'], d['downfall'])
    biomas['relva'][b] = tinta(media(img('block/grass_block_top')), g)
    biomas['folha'][b] = tuple(x * .92 for x in tinta(media(img('block/oak_leaves')), f))
    biomas['mar'][b] = tuple(a * .8 + b_ * .2 for a, b_ in zip(hexa(e.get('water_color', '#3f76e4')), (20, 60, 140)))

def classes(t, maxi):
    li = 1.0
    while True:
        gs = []
        for b, c in sorted(t.items(), key=lambda x: x[0] != 'plains'):
            g = min(gs, key=lambda g: dist(lab(g[0]), lab(c)), default=None)
            if g and dist(lab(g[0]), lab(c)) < li:
                g[1].append(b)
            else:
                gs.append((c, [b]))
        if len(gs) <= maxi:
            return gs
        li += .25
cb = {'relva': classes(biomas['relva'], 14), 'folha': classes(biomas['folha'], 12), 'mar': classes(biomas['mar'], 8)}

TONS = (.70, .85, 1.0, 1.14, 1.28)
paleta, base = [], {}
for k in ('mar', 'relva', 'folha'):
    base[k] = len(paleta)
    paleta += [tuple(x * {'mar': 1.05}.get(k, 1.32) for x in c) for c, _ in cb[k]]  # clareia, como no mapa do jogo
base['bloco'] = len(paleta)
paleta += [tuple(x * 1.08 for x in c) for c, _ in blocos_cor]
assert 0xF000 + len(paleta) * 5 + 2 <= 0xF8FF
def glifo(c, t):
    return chr(0xF000 + c * 5 + t)
NADA = chr(0xF000 + len(paleta) * 5)      # ainda nao visto
PAREDE = chr(0xF001 + len(paleta) * 5)    # parede de caverna
rgb = [tuple(min(255, round(x * t)) for x in c) + (255,) for c in paleta for t in TONS] + [(21, 21, 26, 255), (44, 40, 38, 255)]
print('cores:', len(paleta), 'glifos:', len(rgb), 'limiar:', round(lim, 1))

# ---------------------------------------------------------------- funcoes de cor
limpa(FN / 'cor', FN / 'linha', FN / 'cel', FN / 'relevo', DP / 'tags/block/cor', DP / 'tags/worldgen')
for v in 'cor0 cor1 cor2 agua celula linha relevo caverna'.split():
    (FN / (v + '.mcfunction')).unlink(missing_ok=True)
for v in 'abeto amarela areia areiav betula caminho cascalho cereja escura folha fria gelo grama laranja lava madeira nether neve palido terra vermelha'.split():
    (DP / f'tags/block/{v}.json').unlink(missing_ok=True)

T = DP / 'tags/block/cor'
POR = 14
gs = [list(range(i, min(i + POR, len(blocos_cor)))) for i in range(0, len(blocos_cor), POR)]
for i, (_, bs) in enumerate(blocos_cor):
    dump(T / f'c{i}.json', {'values': ['minecraft:' + b for b in bs]})
for gi, g in enumerate(gs):
    dump(T / f'g{gi}.json', {'values': [f'#mapa:cor/c{i}' for i in g]})
dump(T / 'relva.json', {'values': ['minecraft:' + b for b in RELVA if b in blocos]})
dump(T / 'folha.json', {'values': ['minecraft:' + b for b in FOLHA]})
# Sem a serapilheira: a textura dela e cinza e mancharia o chao das florestas
capas = ['snow', 'moss_carpet', 'pale_moss_carpet', 'pink_petals', 'wildflowers'] + [b for b in blocos if b.endswith('_carpet') and 'moss' not in b]
dump(DP / 'tags/block/capa.json', {'values': ['minecraft:' + b for b in capas if b in blocos]})
for k in cb:
    for i, (_, bs) in enumerate(cb[k]):
        dump(DP / f'tags/worldgen/biome/{k}{i}.json', {'values': ['minecraft:' + b for b in bs]})

def poe(c, t):
    return f'data modify storage mapa:t v set value "{glifo(c, t)}"'
def por_bioma(k, t):
    # a classe 0 (a mais comum) fica por ultimo, sem teste
    return [f'execute if biome ~ ~ ~ #mapa:{k}{i} run return run ' + poe(base[k] + i, t) for i in range(1, len(cb[k]))] + [poe(base[k], t)]
pedra = base['bloco'] + next(i for i, (_, g) in enumerate(blocos_cor) if 'stone' in g)
for t in range(5):
    func(f'cor/{t}/topo', ['# Neve fina e tapetes cobrem a cor do bloco de baixo',
                           f'execute if block ~ ~1 ~ #mapa:capa positioned ~ ~1 ~ run return run function mapa:cor/{t}/raiz',
                           f'function mapa:cor/{t}/raiz'])
    func(f'cor/{t}/raiz', [f'execute if block ~ ~ ~ #mapa:cor/relva run return run function mapa:cor/{t}/relva',
                           'execute if block ~ ~ ~ #mapa:agua run return run function mapa:cor/agua',
                           f'execute if block ~ ~ ~ #mapa:cor/folha run return run function mapa:cor/{t}/folha']
         + [f'execute if block ~ ~ ~ #mapa:cor/g{i} run return run function mapa:cor/{t}/g{i}' for i in range(len(gs))] + [poe(pedra, t)])
    for gi, g in enumerate(gs):
        func(f'cor/{t}/g{gi}', [f'execute if block ~ ~ ~ #mapa:cor/c{i} run return run ' + poe(base['bloco'] + i, t) for i in g[:-1]] + [poe(base['bloco'] + g[-1], t)])
    for k in cb:
        func(f'cor/{t}/{k}', por_bioma(k, t))
func('cor/agua', ['# Quanto mais funda, mais escura'] +
     [f'execute if block ~ ~-{p} ~ #mapa:agua run return run function mapa:cor/{t}/mar' for p, t in ((12, 0), (6, 1), (3, 2), (1, 3))] + ['function mapa:cor/4/mar'])

# ---------------------------------------------------------------- leitura do terreno
ZOOMS = (1, 2, 4, 8)
N = 33
nada = f'data modify storage mapa:t v set value "{NADA}"'
for z in ZOOMS:
    d2 = 2 if z == 1 else 3
    func(f'relevo/{z}', ['# 0 = mais escuro (o norte e bem mais alto) ... 4 = mais claro',
        f'execute unless block ~ ~1 ~-{z} #mapa:passa unless block ~ ~{d2} ~-{z} #mapa:passa run return run function mapa:cor/0/topo',
        f'execute unless block ~ ~1 ~-{z} #mapa:passa run return run function mapa:cor/1/topo',
        f'execute if block ~ ~ ~-{z} #mapa:passa if block ~ ~-{d2 - 1} ~-{z} #mapa:passa run return run function mapa:cor/4/topo',
        f'execute if block ~ ~ ~-{z} #mapa:passa run return run function mapa:cor/3/topo',
        'function mapa:cor/2/topo'])
    func(f'cel/s{z}', [f'execute unless loaded ~ ~ ~ run return run {nada}', nada,
                       f'execute positioned over motion_blocking positioned ~ ~-1 ~ run function mapa:relevo/{z}'])
func('cel/c', [f'execute unless loaded ~ ~ ~ run return run {nada}',
    'execute if block ~ ~ ~ #mapa:agua run return run function mapa:cor/2/mar',
    'execute unless block ~ ~ ~ #mapa:passa if block ~ ~1 ~ #mapa:passa run return run function mapa:cor/4/topo',
    f'execute unless block ~ ~ ~ #mapa:passa run return run data modify storage mapa:t v set value "{PAREDE}"'] +
    [x for p, t in ((1, 2), (2, 1), (3, 1), (4, 0), (5, 0)) for x in (
        f'execute if block ~ ~-{p} ~ #mapa:agua positioned ~ ~-{p} ~ run return run function mapa:cor/1/mar',
        f'execute if block ~ ~-{p} ~ minecraft:lava positioned ~ ~-{p} ~ run return run function mapa:cor/3/raiz',
        f'execute unless block ~ ~-{p} ~ #mapa:passa positioned ~ ~-{p} ~ run return run function mapa:cor/{t}/raiz')] + [nada])
def leitura(nome, n, z, cel, dest):
    func(nome, [x for i in range(n) for x in (
        f'execute positioned ~{i * z or ""} ~ ~ run function mapa:cel/{cel}',
        f'data modify storage mapa:t {dest}.k{i} set from storage mapa:t v')])
for z in ZOOMS:
    leitura(f'linha/s{z}', N, z, f's{z}', 'c')
    leitura(f'linha/c{z}', N, z, 'c', 'c')
leitura('atlas/les', 32, 2, 's2', 'w')
leitura('atlas/lec', 32, 2, 'c', 'w')
# mapa:perto guarda 2 blocos por celula so do que foi visto ha pouco; mapa:atlas guarda 4 por celula para sempre
func('atlas/junta', ['$data modify storage mapa:perto d$(d)."$(tx)_$(tz)".h$(r) set value "' + ''.join(f'$(k{i}){MENOS}' for i in range(32)) + '"'])
func('atlas/junta4', ['$data modify storage mapa:atlas d$(d)."$(tx)_$(tz)".r$(r4) set value "' + ''.join(f'$(k{i}){MENOS}' for i in range(0, 32, 2)) + '"'])
# versao reduzida (16 blocos por celula), usada no zoom afastado do mapa grande
mini = []
for m in range(4):
    mini += [f'$data modify storage mapa:t n.a{c} set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r{m * 4 + 1} {(c * 4 + 1) * 2} {(c * 4 + 1) * 2 + 2}' for c in range(4)]
    mini += [f'data modify storage mapa:t n.l set value {m}', 'function mapa:atlas/mini2 with storage mapa:t n']
func('atlas/mini', ['$data modify storage mapa:t n set value {d:$(d),t:"$(tx)_$(tz)"}'] + mini)
func('atlas/mini2', ['$data modify storage mapa:atlas d$(d)."$(t)".m$(l) set value "$(a0)$(a1)$(a2)$(a3)"'])
anel = sorted(((x, z) for x in range(-3, 4) for z in range(-2, 3)), key=lambda p: (max(abs(p[0]), abs(p[1])), p))

# ---------------------------------------------------------------- mapa grande: 192 x 96 celulas
GC, GL = 192, 96
vazio = (NADA + MENOS)
# niveis: 0 = 2 blocos por celula (384x192), 1 = 4 (768x384), 2 = 16 (3072x1536)
NIVEIS = ((0, 6, 32, 'h', 'perto'), (1, 12, 16, 'r', 'atlas'), (2, 48, 4, 'm', 'atlas'))
for niv, cols, rows, pre, onde in NIVEIS:
    func(f'grande/junta{niv}', ['$data modify storage mapa:g p$(o).r$(n) set value "' + ''.join(f'$(c{i})' for i in range(cols)) + '"'])
    func(f'grande/le{niv}', [f'$data modify storage mapa:t k.c{i} set from storage mapa:{onde} d$(d)."$(x{i})_$(z)"' for i in range(cols)])
    func(f'grande/faixa{niv}', ['# Uma fileira de pedacos do atlas por vez', 'data modify storage mapa:t k set value {}',
        f'function mapa:grande/le{niv} with storage mapa:t y'] + [x for r in range(rows) for x in
        [f'data modify storage mapa:t j merge from storage mapa:c j{niv}'] +
        [f'data modify storage mapa:t j.c{i} set from storage mapa:t k.c{i}.{pre}{r}' for i in range(cols)] +
        ['execute store result storage mapa:t j.n int 1 run scoreboard players get #n mm.v',
         f'function mapa:grande/junta{niv} with storage mapa:t j', 'scoreboard players add #n mm.v 1']])
func('grande/colunas', ['execute store result storage mapa:t y.x0 int 1 run scoreboard players get #x mm.v'] +
     [x for i in range(1, 48) for x in ('scoreboard players add #x mm.v 1', f'execute store result storage mapa:t y.x{i} int 1 run scoreboard players get #x mm.v')])
for s, w in (('n', GC // 2), ('d', GC)):
    c = [{'text': '\ue600', 'font': f'mapa:g{s}', 'color': 'white', 'shadow_color': 0}]
    c += [{'text': f'$(r{i}){VOLTA}', 'font': f'mapa:g{s}{i}'} for i in range(GL)] + [{'text': '\ue601', 'font': f'mapa:g{s}'}]
    func(f'grande/envia_{s}', ['$title @s title ' + json.dumps(c, ensure_ascii=False, separators=(',', ':'))])

# ---------------------------------------------------------------- texturas e fontes
TX = RP / 'textures/font'
F = RP / 'font'
for p in list(F.glob('f*.json')) + list(F.glob('g*.json')) + list(F.glob('i*.json')):
    p.unlink()
def folha(nome, w, h, pinta, rgb=rgb):
    """Uma textura com todas as cores; cada glifo tem w x h e so o retangulo 'pinta' preenchido."""
    lin = -(-len(rgb) // 64)
    im = Image.new('RGBA', (64 * w, lin * h))
    d = ImageDraw.Draw(im)
    for i, c in enumerate(rgb):
        x, y = i % 64 * w, i // 64 * h
        d.rectangle((x + pinta[0], y + pinta[1], x + pinta[2], y + pinta[3]), fill=c)
    im.save(TX / (nome + '.png'), optimize=True)
letras = [chr(0xF000 + i) for i in range(len(rgb))]
letras += [NUL] * (-len(letras) % 64)
GRADE = [''.join(letras[i:i + 64]) for i in range(0, len(letras), 64)]
ESP = {'type': 'reference', 'id': 'mapa:espaco'}
folha('terreno', 3, 8, (0, 0, 2, 2))
for i in range(N):
    dump(F / f'f{i}.json', {'providers': [ESP, {'type': 'bitmap', 'file': 'mapa:font/terreno.png', 'height': 8, 'ascent': 7 - 3 * i, 'chars': GRADE}]})
# mapa grande. Titulo: escala 4, texto em y = -10, topo do glifo em y + 7 - ascent
ALT = (2, 12, 24, 48)
usadas = set()
def alt(a):
    return next(h for h in ALT if h >= a)
for i in range(GL):
    a, impar = -3 + 24 - i // 2, i % 2
    h = alt(a); usadas.add(('n', h, impar))
    dump(F / f'gn{i}.json', {'providers': [{'type': 'space', 'advances': {MENOS: -1.5, VOLTA: -GC / 2}},
         {'type': 'bitmap', 'file': f'mapa:font/gn{h}_{impar}.png', 'height': h, 'ascent': a, 'chars': GRADE}]})
    a = -3 + 48 - i
    h = alt(a); usadas.add(('d', h, 0))
    dump(F / f'gd{i}.json', {'providers': [{'type': 'space', 'advances': {MENOS: -1, VOLTA: -GC}},
         {'type': 'bitmap', 'file': f'mapa:font/gd{h}.png', 'height': h, 'ascent': a, 'chars': GRADE}]})
for p in TX.glob('g[nd]*.png'):
    p.unlink()
PAPEL = rgb[:-2] + [(205, 184, 143, 255)] + rgb[-1:]   # no mapa grande, o que falta explorar e papel
for s, h, k in usadas:
    folha(f'gn{h}_{k}', 1, h * 2, (0, k, 0, k), PAPEL) if s == 'n' else folha(f'gd{h}', 1, h, (0, 0, 0, 0), PAPEL)
def moldura(nome, w, h, b):
    """Moldura de madeira em duas metades (o jogo nao aceita glifo com mais de 256 pixels)."""
    im = Image.new('RGBA', (w, h), PAPEL[-2])
    d = ImageDraw.Draw(im)
    for i in range(b):
        c = (38, 24, 14) if i == 0 or 0 < b - 1 == i > 1 else (150, 104, 60) if i < b / 2 else (112, 74, 42)
        d.rectangle((i, i, w - 1 - i, h - 1 - i), outline=c + (255,))
    for k in range(2):
        im.crop((k * w // 2, 0, (k + 1) * w // 2, h)).save(TX / f'{nome}{k}.png')
moldura('gnm', 392, 200, 4); moldura('gdm', 388, 196, 2)
for s, hh, a, w, larg in (('n', 50, 22, 98, GC // 2), ('d', 98, 46, 194, GC)):
    # \ue600 = fundo sem andar; \ue601 = largura total, que centraliza o mapa
    dump(F / f'g{s}.json', {'providers': [{'type': 'space', 'advances': {'\ue602': -1, '\ue603': -w, '\ue601': larg}},
         *({'type': 'bitmap', 'file': f'mapa:font/g{s}m{k}.png', 'height': hh, 'ascent': a, 'chars': [c]} for k, c in enumerate('\ue600\ue604'))]})
    p = FN / f'grande/envia_{s}.mcfunction'
    p.write_text(p.read_text('utf8').replace('"\ue600"', '"\ue602\ue600\ue602\ue604\ue603"', 1), 'utf8', newline='\n')

# ---------------------------------------------------------------- icones
# 0 amigo, 1 amigo longe, 2 ping, 3..10 marcacoes
IC = ['''
..111....
.11111...
.11111...
.11111...
..111....''', '''
.........
..111....
..111....
..111....
.........''', '''
....1....
...111...
..11111..
.1111111.
..11111..
...111...
....1....''', '''
....1....
...111...
..11111..
.1111111.
.11...11.
.11...11.
.11...11.''', '''
.1111111.
.1.....1.
.1111111.
.111.111.
.1111111.
.1111111.''', '''
.11111...
1....11..
......11.
.....1.1.
....1..1.
...1...1.
..1......''', '''
.11111...
1111111..
1..1..1..
1111111..
.11111...
.1.1.1...''', '''
.1111111.
.1.....1.
.1.1.1.1.
.1..1..1.
.1.1.1.1.
.1.....1.
.1111111.''', '''
...1.....
..111.1..
..11111..
.111111..
.11.111..
..1111...''', '''
..11.11..
.1111111.
.1111111.
..11111..
...111...
....1....''', '''
....1....
....1....
.1111111.
..11111..
..11111..
.11...11.''']
def icone(s):
    im = Image.new('RGBA', (9, 9))
    ls = s.strip('\n').split('\n')
    oy = (9 - len(ls)) // 2
    on = {(x, y + oy) for y, l in enumerate(ls) for x, ch in enumerate(l) if ch == '1'}
    for x, y in on:
        for dx in (-1, 0, 1):
            for dy in (-1, 0, 1):
                if 0 <= x + dx < 9 and 0 <= y + dy < 9:
                    im.putpixel((x + dx, y + dy), (0, 0, 0, 255))
    for p in on:
        im.putpixel(p, (255, 255, 255, 255))
    for y in (0, 8):  # garante a mesma largura para todos
        for x in (0, 8):
            if im.getpixel((x, y))[3] == 0:
                im.putpixel((x, y), (0, 0, 0, 1))
    return im
icones = [icone(s) for s in IC]
setas = Image.open(TX / 'setas.png').convert('RGBA')
for i in range(16):
    im = Image.new('RGBA', (9, 9)); im.paste(setas.crop((i * 7, 0, i * 7 + 7, 9)), (1, 0))
    for x in (0, 8):
        im.putpixel((x, 0), (0, 0, 0, 1))
    icones.append(im)
# 27 = lapide. Fica depois das setas para nao mudar o codigo dos outros icones
icones.append(icone('''
..11111..
.1111111.
.111.111.
.11...11.
.111.111.
.111.111.
.1111111.'''))
NI = len(icones)
CI = ''.join(chr(0xEE80 + i) for i in range(NI))
def folha_ic(nome, h):
    im = Image.new('RGBA', (9 * NI, h))
    for i, x in enumerate(icones):
        im.paste(x, (9 * i, 0))
    im.save(TX / (nome + '.png'), optimize=True)
for p in TX.glob('ic*.png'):
    p.unlink()
for h in (9, 32, 64, 112):
    folha_ic(f'ic{h}', h)
def altic(a):
    return next(h for h in (9, 32, 64, 112) if h >= a)
LI = GL // 2
# subtitulo: escala 2, texto em y = +5
for i in range(LI):
    for s, a in (('n', 63 - 2 * i), ('d', 110 - 4 * i)):
        dump(F / f'i{s}{i}.json', {'providers': [ESP, {'type': 'bitmap', 'file': f'mapa:font/ic{altic(a)}.png', 'height': altic(a), 'ascent': a, 'chars': [CI]}]})
dump(F / 'leg.json', {'providers': [ESP, {'type': 'space', 'advances': {' ': 4}},
     {'type': 'bitmap', 'file': 'mapa:font/ic9.png', 'height': 9, 'ascent': -3, 'chars': [CI]},
     {'type': 'bitmap', 'file': 'minecraft:font/ascii.png', 'ascent': -4, 'chars': [
         NUL * 16, NUL * 16] + [''.join(chr(r * 16 + c) if 32 < r * 16 + c < 127 else NUL for c in range(16)) for r in range(2, 8)] + [NUL * 16] * 8}]})
# icones na bussola
b = json.loads((F / 'bussola.json').read_text('utf8'))
b['providers'] = [p for p in b['providers'] if 'ic9' not in p.get('file', '')] + [{'type': 'bitmap', 'file': 'mapa:font/ic9.png', 'height': 9, 'ascent': -2, 'chars': [CI]}]
dump(F / 'bussola.json', b)

# ---------------------------------------------------------------- bichos novos
def E_(n, *c):
    return img('entity/' + n).crop(c).resize((8, 8), Image.BOX)
def desenho(p, s):
    im = Image.new('RGBA', (8, 8))
    for y, l in enumerate(s.split()):
        for x, ch in enumerate(l):
            im.putpixel((x, y), hexa(p[ch]) + (255,))
    return im
magma = desenho({'a': '#3a0a02', 'b': '#1c0401', 'o': '#ff7a18', 'y': '#ffd23c'}, 'abaabaab baabaaba aooabooa ayoabyoa baabaaba abaoobab baobboab aabaabaa')
sapo = desenho({'a': '#c8703c', 'b': '#e0945c', 'k': '#1a0f08', 'w': '#f3dfb0', '.': '#8a4522'}, '.aa..aa. aka..aka aaaaaaaa abbbbbba a.bbbb.a aw....wa awwwwwwa .aaaaaa.')
tartaruga = desenho({'a': '#3fa045', 'b': '#57c25a', 'k': '#0d150c', 'w': '#ffffff', 'c': '#c9c184', '.': '#2c7a33'}, '..aaaa.. .abbbba. abbbbbba wkbbbbkw abbbbbba abbbbbba .cccccc. ..cccc..')
NOVOS = [  # hostil?, tipos, rosto
    (1, 'ghast', E_('ghast/ghast', 32, 32, 64, 64)), (0, 'happy_ghast', E_('ghast/happy_ghast', 32, 32, 64, 64)),
    (1, 'vex', E_('illager/vex', 5, 5, 10, 10)), (1, 'hoglin', E_('hoglin/hoglin', 80, 3, 94, 19)), (1, 'zoglin', E_('hoglin/zoglin', 80, 3, 94, 19)),
    (1, 'ravager', E_('illager/ravager', 16, 20, 32, 36)), (1, 'guardian', E_('guardian/guardian', 16, 16, 28, 28)),
    (1, 'elder_guardian', E_('guardian/guardian_elder', 16, 16, 28, 28)), (1, 'shulker', E_('shulker/shulker', 6, 58, 12, 64)),
    (1, 'warden', E_('warden/warden', 10, 42, 26, 58)), (1, 'breeze', E_('breeze/breeze', 8, 8, 16, 16)), (1, 'creaking', E_('creaking/creaking', 6, 6, 12, 16)),
    (1, 'phantom', E_('phantom/phantom', 4, 2, 13, 8)), (1, 'magma_cube', magma), (1, 'endermite', E_('endermite/endermite', 2, 2, 10, 10)),
    (1, 'silverfish', E_('silverfish/silverfish', 1, 0, 9, 7)), (1, 'illusioner', E_('illager/illusioner', 8, 9, 16, 17)),
    (1, 'wither', E_('wither/wither', 8, 8, 16, 16)), (1, 'ender_dragon', E_('enderdragon/dragon', 128, 46, 144, 62)),
    (1, 'camel_husk', E_('camel/camel_husk', 26, 6, 37, 17)), (1, 'zombie_nautilus', E_('nautilus/zombie_nautilus', 16, 0, 30, 14)),
    (0, 'llama trader_llama', E_('llama/llama_creamy', 6, 20, 14, 28)), (0, 'goat', E_('goat/goat', 36, 52, 57, 63)), (0, 'turtle', tartaruga),
    (0, 'camel', E_('camel/camel', 26, 6, 37, 17)), (0, 'sniffer', E_('sniffer/sniffer', 18, 44, 33, 56)), (0, 'armadillo', E_('armadillo/armadillo', 43, 16, 50, 22)),
    (0, 'parrot', E_('parrot/parrot_red_blue', 2, 2, 8, 7)), (0, 'panda', E_('panda/panda', 9, 14, 22, 24)), (0, 'polar_bear', E_('bear/polarbear', 7, 7, 14, 14)),
    (0, 'frog', sapo), (0, 'axolotl', E_('axolotl/axolotl_lucy', 4, 5, 14, 11)), (0, 'strider', E_('strider/strider', 16, 16, 32, 30)),
    (0, 'snow_golem', E_('snow_golem/snow_golem', 8, 8, 16, 16)), (0, 'allay', E_('allay/allay', 5, 5, 10, 10)), (0, 'bat', E_('bat/bat', 1, 7, 8, 13)),
    (0, 'dolphin', E_('dolphin/dolphin', 2, 6, 18, 13)), (0, 'copper_golem', E_('copper_golem/copper_golem', 9, 9, 19, 15)),
    (0, 'nautilus', E_('nautilus/nautilus', 16, 0, 30, 14)), (0, 'tadpole', E_('tadpole/tadpole', 2, 2, 9, 5)), (0, 'cod', E_('fish/cod', 11, 2, 21, 8)),
    (0, 'salmon', E_('fish/salmon', 22, 1, 31, 7)), (0, 'pufferfish', E_('fish/pufferfish', 8, 8, 16, 16)),
]
tipos = {n.split('/')[-1][:-5] for n in NOMES if re.fullmatch(r'data/minecraft/loot_table/entities/\w+\.json', n)}
bi = Image.new('RGBA', (8 * len(NOVOS), 8), (0, 0, 0, 255))
for i, (_, _, im) in enumerate(NOVOS):
    bi.paste(im, (8 * i, 0), im)
bi.save(TX / 'bichos2.png')
CB = ''.join(chr(0xEE00 + i) for i in range(len(NOVOS)))
PRIM = 37   # os 37 primeiros rostos ja existiam
cl = (FN / 'classificar.mcfunction').read_text('utf8').splitlines()
cl = [l for l in cl if not (m := re.search(r'mm\.tipo (\d+)$', l)) or int(m[1]) < PRIM or int(m[1]) == 99]
for i, (_, ts, _) in enumerate(NOVOS):
    for t in ts.split():
        cl.append(f'execute if entity @s[type=minecraft:{t}] run return run scoreboard players set @s mm.tipo {PRIM + i}')
func('classificar', cl)
for i in range(N):
    p = F / f'o{i}.json'
    d = json.loads(p.read_text('utf8'))
    d['providers'] = [x for x in d['providers'] if 'bichos2' not in x.get('file', '') and 'ic9' not in x.get('file', '')]
    d['providers'] += [{'type': 'bitmap', 'file': 'mapa:font/bichos2.png', 'height': 8, 'ascent': 7 - 3 * i + 3, 'chars': [CB]},
                       {'type': 'bitmap', 'file': 'mapa:font/ic9.png', 'height': 9, 'ascent': min(9, 10 - 3 * i), 'chars': [CI]}]
    b8 = next(x for x in d['providers'] if x.get('file') == 'mapa:font/bichos.png')
    d['providers'][-2]['ascent'] = b8['ascent']
    dump(p, d)

# ---------------------------------------------------------------- tabelas
fixas = AQUI / 'tabelas_base.mcfunction'
tab = []
for l in fixas.read_text('utf8').splitlines():
    if l.startswith('data modify storage mapa:c f set value '):
        f = json.loads(l.split(' set value ', 1)[1])[:PRIM]
        for i, (h, _, _) in enumerate(NOVOS):
            f.append([x.replace('\ue420', CB[i]).replace('\ue480', '\ue481' if h else '\ue480') for x in f[0]])
        l = 'data modify storage mapa:c f set value ' + txt(f)
    tab.append(l)

# ---------------------------------------------------------------- bichos no mapa grande
# As mesmas carinhas do minimapa (moldura + rosto), ja montadas em 10x10 e desenhadas na metade do tamanho
def glifos(fonte):
    g = {}
    for p in json.loads((F / f'{fonte}.json').read_text('utf8'))['providers']:
        if p['type'] != 'bitmap':
            continue
        ns, arq = p['file'].split(':')
        im = Image.open(TX / arq.split('/')[-1]).convert('RGBA') if ns == 'mapa' else img(arq[:-4]).convert('RGBA')
        w, h = im.width // len(p['chars'][0]), im.height // len(p['chars'])
        for y, l in enumerate(p['chars']):
            for x, ch in enumerate(l):
                if ch != NUL and ch not in g:
                    c = im.crop((x * w, y * h, x * w + w, y * h + h))
                    e = p['height'] / h
                    larg = max([i + 1 for i in range(w) if c.crop((i, 0, i + 1, h)).getextrema()[3][1]] or [0])
                    c = c.resize((max(1, round(w * e)), p['height']), Image.NEAREST)
                    g[ch] = (c, p['ascent'], int(0.5 + larg * e) + 1)
    return g
ESPACOS = json.loads((F / 'espaco.json').read_text('utf8'))['providers'][0]['advances']
def montar(t, g):
    x, partes = 0, []
    for ch in t:
        if ch in g:
            partes.append((x, -g[ch][1], g[ch][0])); x += g[ch][2]
        else:
            x += ESPACOS[ch]
    todos = Image.new('RGBA', (400, 400))
    for px, py, im in partes:
        todos.alpha_composite(im, (px + 100, py + 100))
    r = todos.crop(todos.getbbox())
    assert r.width <= 10 and r.height <= 10, r.size
    q = Image.new('RGBA', (10, 10)); q.paste(r, ((10 - r.width) // 2, (10 - r.height) // 2))
    for x in (0, 9):  # garante a mesma largura para todos
        if q.getpixel((x, 0))[3] == 0:
            q.putpixel((x, 0), (0, 0, 0, 1))
    return q
tb = {m[1]: json.loads(m[2]) for m in (re.match(r'data modify storage mapa:c (f|h|m) set value (.*)', l) for l in tab) if m}
g = glifos('o16')
rostos = [montar(x[16], g) for x in tb['f']] + [montar(tb['m'][16], g), montar(tb['h'][16], g)]
MANSO = len(rostos) - 2
CR = ''.join(chr(0xEF00 + i) for i in range(len(rostos)))
for h in (5, 32, 64, 112):
    im = Image.new('RGBA', (10 * len(rostos), 2 * h))
    for i, x in enumerate(rostos):
        im.paste(x, (10 * i, 0))
    im.save(TX / f'rosto{h}.png', optimize=True)
for i in range(LI):
    for s, a in (('n', 61 - 2 * i), ('d', 108 - 4 * i)):
        h = next(h for h in (5, 32, 64, 112) if h >= a)
        d = json.loads((F / f'i{s}{i}.json').read_text('utf8'))
        d['providers'].append({'type': 'bitmap', 'file': f'mapa:font/rosto{h}.png', 'height': h, 'ascent': a, 'chars': [CR]})
        dump(F / f'i{s}{i}.json', d)
def tabela(n, v):
    tab.append(f'data modify storage mapa:c {n} set value ' + json.dumps(v, ensure_ascii=False, separators=(',', ':')))
# icones 9x9 no minimapa, centrados na celula de 3 pixels
tabela('i', [[sp(3 * c - 3) + CI[k] + sp(-(3 * c - 3) - 10) for c in range(N)] for k in range(11)])
tabela('ic', list(CI))
tabela('an', [sp(c - 4) for c in range(GC)]); tabela('bn', [sp(-(c - 4) - 10) for c in range(GC)])
tabela('ad', [sp(2 * c - 3) for c in range(GC)]); tabela('bd', [sp(-(2 * c - 3) - 10) for c in range(GC)])
# bichos no mapa grande: 5 de largura, centrados na coluna
tabela('ro', list(CR))
tabela('rn', [sp(c - 2) for c in range(GC)]); tabela('sn', [sp(-(c - 2) - 6) for c in range(GC)])
tabela('rd', [sp(2 * c - 1) for c in range(GC)]); tabela('sd', [sp(-(2 * c - 1) - 6) for c in range(GC)])
# bussola: 4/3 de pixel por grau, de -66 a 66
tabela('u', [[sp(round((g - 66) * 4 / 3) - 4), sp(-(round((g - 66) * 4 / 3) - 4) - 10)] for g in range(133)])
tabela('es', [{'x': x, 'z': z} for x, z in anel])
for niv, cols, rows, *_ in NIVEIS:
    tabela(f'j{niv}', {f'c{i}': vazio * rows for i in range(cols)})
tabela('cores', ['white', 'red', 'aqua', 'green', 'yellow', 'light_purple', 'gold', 'blue', 'dark_green', 'dark_aqua', 'dark_red', 'dark_purple', 'gray', 'dark_blue', '#ff9ecf', '#b8ff5c', '#c98a4b'])
tabela('mn', ['Base', 'Bau', 'Mina', 'Perigo', 'Portal', 'Fazenda', 'Favorito', 'Vila'])
tabela('mc', ['aqua', 'gold', 'gray', 'red', 'light_purple', 'green', '#ff7aa8', 'yellow'])
tab.append('# Limpa as versoes antigas, que usavam o painel lateral')
for i in range(1, 12):
    tab += [f'team remove mapa{i}', f'scoreboard objectives remove mapa.{i}']
for i in range(1, 17):
    for k in 'pb':
        tab += [f'bossbar add mapa:{k}{i} ""', f'bossbar set mapa:{k}{i} color white', f'bossbar set mapa:{k}{i} players']
    tab += [f'data modify storage mapa:b p{i} set value {{o:{i}}}', f'data modify storage mapa:g p{i} set value {{}}']
func('tabelas', tab)
print('bichos com rosto:', PRIM + len(NOVOS), 'fontes:', len(list(F.glob('*.json'))))
if '-v' in sys.argv:
    for k in cb:
        print(k, [(tuple(round(x) for x in c), b[:4]) for c, b in cb[k]])
