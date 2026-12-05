"""Gera <id>-favicon.svg, <id>-favicon-{16,32,48}.png e <id>-favicon.ico em ecossistema/<id>/.

Uso (na raiz do repositório):  python -I fonte/favicons.py
Precisa de Playwright com Chromium (pip install playwright; playwright install chromium).

Conforme docs/PADRAO-DE-INTERFACE.md (seção 6.1), o favicon é o próprio ícone oficial:
o quadrado creme arredondado com o símbolo centralizado, nunca o símbolo transparente isolado.
O .ico leva as três imagens PNG (16, 32 e 48 px), como o de ClassClavis e ClassAtrium.
"""
import json
import re
import struct
from pathlib import Path
from playwright.sync_api import sync_playwright

RAIZ = Path(__file__).resolve().parent.parent
ECO = RAIZ / "ecossistema"
TAMANHOS = (16, 32, 48)
def origem(fid):
    return (ECO / fid / f"{fid}-icone.svg").read_text(encoding="utf-8")


def ico(pngs):
    cab = struct.pack("<HHH", 0, 1, len(pngs))
    pos = 6 + 16 * len(pngs)
    ent = b""
    for t, dado in pngs:
        ent += struct.pack("<BBBBHHII", t % 256, t % 256, 0, 0, 1, 32, len(dado), pos)
        pos += len(dado)
    return cab + ent + b"".join(d for _, d in pngs)


def main():
    ids = [f["id"] for f in json.loads((ECO / "ecossistema.json").read_text(encoding="utf-8"))["ferramentas"]]
    with sync_playwright() as p:
        nav = p.chromium.launch()
        for fid in ids:
            svg = re.sub(r"<\?xml[^>]*\?>", "", origem(fid)).strip()
            (ECO / fid / f"{fid}-favicon.svg").write_text(svg + "\n", encoding="utf-8")
            pngs = []
            for t in TAMANHOS:
                pg = nav.new_page(viewport={"width": t, "height": t})
                corpo = re.sub(r"<svg ", f'<svg width="{t}" height="{t}" style="display:block" ', svg, count=1)
                pg.set_content(f'<html><body style="margin:0;background:transparent">{corpo}</body></html>')
                arq = ECO / fid / f"{fid}-favicon-{t}.png"
                pg.screenshot(path=str(arq), omit_background=True)
                pg.close()
                pngs.append((t, arq.read_bytes()))
            (ECO / fid / f"{fid}-favicon.ico").write_bytes(ico(pngs))
            print(fid, "ok")
        nav.close()


if __name__ == "__main__":
    main()
