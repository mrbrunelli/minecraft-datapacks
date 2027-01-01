"""Gera os zips prontos para instalar em dist/.  Uso: python empacotar.py"""
import json, pathlib, zipfile
R = pathlib.Path(__file__).resolve().parent
(R / 'dist').mkdir(exist_ok=True)
for pasta, nome in (('arvore', 'arvore-datapack'), ('ping', 'ping-datapack'), ('minimapa/datapack', 'minimapa-datapack'), ('minimapa/resourcepack', 'minimapa-texturas')):
    b = R / pasta
    arqs = sorted(p for p in b.rglob('*') if p.is_file())
    for p in arqs:
        if p.suffix == '.json':
            json.loads(p.read_text('utf8'))
    # Conteudo igual ao do zip atual: nao mexe, para so mudar no git o que mudou de verdade
    alvo, novo = R / 'dist' / (nome + '.zip'), {p.relative_to(b).as_posix(): p.read_bytes() for p in arqs}
    if alvo.exists():
        with zipfile.ZipFile(alvo) as z:
            if {n: z.read(n) for n in z.namelist()} == novo:
                print(nome, 'sem mudancas')
                continue
    with zipfile.ZipFile(R / 'dist' / (nome + '.zip'), 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for p in arqs:
            z.write(p, p.relative_to(b).as_posix())
    print(nome, len(arqs), 'arquivos', (R / 'dist' / (nome + '.zip')).stat().st_size // 1024, 'KB')
