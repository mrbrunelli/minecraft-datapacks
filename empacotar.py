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
    with zipfile.ZipFile(R / 'dist' / (nome + '.zip'), 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for p in arqs:
            z.write(p, p.relative_to(b).as_posix())
    print(nome, len(arqs), 'arquivos', (R / 'dist' / (nome + '.zip')).stat().st_size // 1024, 'KB')
