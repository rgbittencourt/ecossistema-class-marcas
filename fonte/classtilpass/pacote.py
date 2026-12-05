"""Gera o pacote de implementação da marca ClassTilpass em ferramentas/classtilpass/.

Uso (na raiz do repositório):  python -I fonte/classtilpass/pacote.py <pasta-das-fontes>
Fontes na pasta (Google Fonts, OFL): DMSans.ttf, Newsreader-Italic.ttf, DMMono-Regular.ttf.
Precisa de fontTools, uharfbuzz e Playwright com Chromium.
Mesma estrutura do pacote do ClassClavis: svg/, png/, web/, tokens/ e LEIA-ME.md.
"""
import json
import re
import shutil
import struct
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(RAIZ / "fonte" / "classatrium"))
from ecossistema import texto, SANS, SERIF, MONO  # noqa: E402
from playwright.sync_api import sync_playwright  # noqa: E402

FONTES = sys.argv[1]
SAI = RAIZ / "ferramentas" / "classtilpass"
N, C, CT, K, P, T2 = "#14213D", "#E76F51", "#BF4C34", "#FFF8ED", "#FBF6EC", "#4A5263"
PECA = ("M50 54H58.5C60.5 54 61 52 59.8 50.4C57.6 47.6 59.4 42.5 64 42.5C68.6 42.5 70.4 47.6 68.2 50.4"
        "C67 52 67.5 54 69.5 54H80V88H50V76.5C50 74.5 48 74 46.4 75.2C43.6 77.4 38.5 75.6 38.5 71"
        "C38.5 66.4 43.6 64.6 46.4 66.8C48 68 50 67.5 50 65.5Z")
ENCAIXE = ("M50 88V76.5C50 74.5 48 74 46.4 75.2C43.6 77.4 38.5 75.6 38.5 71C38.5 66.4 43.6 64.6 46.4 66.8C48 68 50 67.5 50 65.5V54H58.5C60.5 54 61 52 59.8 50.4C57.6 47.6 59.4 42.5 64 42.5C68.6 42.5 70.4 47.6 68.2 50.4C67 52 67.5 54 69.5 54H80")  # contorno só no encaixe interno: não ultrapassa o arco
CORES = {"cores": (N, K, C, K), "negativo": (K, N, C, N), "mono": (N, K, N, K), "mono-negativo": (K, N, K, N)}


def desenho(v="cores"):
    arco, linha, peca, contorno = CORES[v]
    return (f'<path d="M16 88V44A32 32 0 0 1 80 44V88Z" fill="{arco}"></path>'
            f'<path d="M48 12V88M16 52H80" stroke="{linha}" stroke-width="4"></path>'
            f'<path d="{PECA}" fill="{peca}"></path>'
            f'<path d="{ENCAIXE}" fill="none" stroke="{contorno}" stroke-width="3.5" stroke-linejoin="round"></path>')


def abre(vb, rot="ClassTilpass"):
    return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{vb}" role="img" aria-label="{rot}">'


def simb(x, y, t, v="cores"):
    return f'<svg x="{x}" y="{y}" width="{t}" height="{t}" viewBox="8 10 80 80">{desenho(v)}</svg>'


def nome(x, y, t, cls, til, ancora="start"):
    return texto(FONTES, [("Class", SANS, cls), ("Tilpass", SERIF, til)], x, y, t, ancora)


def svgs():
    s = {}
    s["classtilpass-simbolo"] = abre("8 10 80 80") + desenho() + "</svg>"
    s["classtilpass-simbolo-mono"] = abre("8 10 80 80") + desenho("mono") + "</svg>"
    s["classtilpass-simbolo-negativo"] = abre("8 10 80 80") + f'<rect x="8" y="10" width="80" height="80" fill="{N}"></rect>' + desenho("negativo") + "</svg>"
    s["classtilpass-icone-app"] = abre("0 0 128 128") + f'<rect x="4" y="4" width="120" height="120" rx="28" fill="{K}"></rect><g transform="translate(17.07 17.07) scale(1.0667)">{desenho()}</g></svg>'
    s["classtilpass-apple-touch"] = abre("0 0 128 128") + f'<rect width="128" height="128" fill="{K}"></rect><g transform="translate(17.07 17.07) scale(1.0667)">{desenho()}</g></svg>'
    s["classtilpass-icone-maskable"] = abre("0 0 128 128") + f'<rect width="128" height="128" fill="{K}"></rect><g transform="translate(18.4 16.5) scale(0.95)">{desenho()}</g></svg>'
    for suf, cls, til, v in (("", N, CT, "cores"), ("-mono", N, N, "mono")):
        g, w = nome(116, 86, 64, cls, til)
        W = round(116 + w + 4)
        s[f"classtilpass-logo-horizontal{suf}"] = abre(f"0 0 {W} 128") + simb(0, 8, 112, v) + g + "</svg>"
    g, w = nome(136, 114, 64, K, C)
    W = round(136 + w + 24)
    s["classtilpass-logo-horizontal-negativo"] = abre(f"0 0 {W} 168") + f'<rect width="{W}" height="168" fill="{N}"></rect>' + simb(20, 28, 112, "negativo") + g + "</svg>"
    g, w = nome(0, 0, 60, N, CT)
    W = max(400, round(w + 40))
    g, _ = nome(W / 2, 232, 60, N, CT, "middle")
    s["classtilpass-logo-vertical"] = abre(f"0 0 {W} 260") + simb(W / 2 - 72, 0, 144) + g + "</svg>"
    W2 = W + 40
    g, _ = nome(W2 / 2, 252, 60, K, C, "middle")
    s["classtilpass-logo-vertical-negativo"] = abre(f"0 0 {W2} 300") + f'<rect width="{W2}" height="300" fill="{N}"></rect>' + simb(W2 / 2 - 72, 20, 144, "negativo") + g + "</svg>"
    g1, _ = nome(410, 318, 104, N, CT)
    g2, _ = texto(FONTES, [("Adaptação de materiais, atividades e avaliações", {"font-family": "DM Sans", "font-weight": "500"}, T2)], 412, 378, 28)
    g3, _ = texto(FONTES, [("ECOSSISTEMA DIGITAL DE APRENDIZAGEM CLASS", {**MONO, "letter-spacing": "0.2em"}, "#5A6475")], 150, 556, 18)
    s["classtilpass-og"] = abre("0 0 1200 630", "ClassTilpass — adaptação de materiais, atividades e avaliações") + f'<rect width="1200" height="630" fill="{P}"></rect>' + simb(150, 175, 220) + g1 + g2 + g3 + "</svg>"
    s["favicon"] = s["classtilpass-icone-app"]  # padrão da família: quadrado creme com o símbolo (PADRAO-DE-INTERFACE §6.1)
    return s


def ico(pngs):
    cab = struct.pack("<HHH", 0, 1, len(pngs))
    pos, ent = 6 + 16 * len(pngs), b""
    for t, d in pngs:
        ent += struct.pack("<BBBBHHII", t % 256, t % 256, 0, 0, 1, 32, len(d), pos)
        pos += len(d)
    return cab + ent + b"".join(d for _, d in pngs)


def main():
    if SAI.exists():
        shutil.rmtree(SAI)
    for d in ("svg", "png", "web", "tokens"):
        (SAI / d).mkdir(parents=True)
    s = svgs()
    for k, v in s.items():
        (SAI / "svg" / f"{k}.svg").write_text(v + "\n", encoding="utf-8")
    largura = lambda k: float(re.search(r'viewBox="0 0 ([\d.]+) ([\d.]+)"', s[k]).group(1))
    altura = lambda k: float(re.search(r'viewBox="0 0 ([\d.]+) ([\d.]+)"', s[k]).group(2))
    trabalhos = [("classtilpass-icone-app", "png/classtilpass-icone-app-1024.png", 1024, 1024),
                 ("classtilpass-simbolo", "png/classtilpass-simbolo-512.png", 512, 512),
                 ("classtilpass-simbolo-mono", "png/classtilpass-simbolo-mono-512.png", 512, 512),
                 ("classtilpass-simbolo-negativo", "png/classtilpass-simbolo-negativo-512.png", 512, 512),
                 ("classtilpass-og", "png/classtilpass-og-1200x630.png", 1200, 630),
                 ("classtilpass-icone-app", "web/icon-192.png", 192, 192),
                 ("classtilpass-icone-app", "web/icon-512.png", 512, 512),
                 ("classtilpass-icone-maskable", "web/icon-maskable-192.png", 192, 192),
                 ("classtilpass-icone-maskable", "web/icon-maskable-512.png", 512, 512),
                 ("classtilpass-apple-touch", "web/apple-touch-icon.png", 180, 180)]
    for k in ("classtilpass-logo-horizontal", "classtilpass-logo-horizontal-mono", "classtilpass-logo-horizontal-negativo",
              "classtilpass-logo-vertical", "classtilpass-logo-vertical-negativo"):
        trabalhos.append((k, f"png/{k}.png", round(largura(k) * 2), round(altura(k) * 2)))
    trabalhos += [("favicon", f"web/favicon-{t}.png", t, t) for t in (16, 32, 48)]
    with sync_playwright() as p:
        nav = p.chromium.launch()
        for k, arq, w, h in trabalhos:
            pg = nav.new_page(viewport={"width": w, "height": h})
            corpo = re.sub(r"<svg ", f'<svg width="{w}" height="{h}" style="display:block" ', s[k], count=1)
            pg.set_content(f'<html><body style="margin:0;background:transparent">{corpo}</body></html>')
            pg.screenshot(path=str(SAI / arq), omit_background=True)
            pg.close()
        nav.close()
    web = SAI / "web"
    (web / "favicon.ico").write_bytes(ico([(t, (web / f"favicon-{t}.png").read_bytes()) for t in (16, 32, 48)]))
    shutil.copy(SAI / "svg/favicon.svg", web / "favicon.svg")
    shutil.copy(SAI / "png/classtilpass-og-1200x630.png", web / "og-image.png")
    desc = "Adaptação de materiais, atividades e avaliações por barreira de aprendizagem, no Ecossistema Digital de Aprendizagem Class."
    (web / "site.webmanifest").write_text(json.dumps({
        "name": "ClassTilpass", "short_name": "ClassTilpass", "description": desc, "lang": "pt-BR",
        "start_url": "/", "display": "standalone", "background_color": P, "theme_color": N,
        "icons": [{"src": "/icon-192.png", "sizes": "192x192", "type": "image/png", "purpose": "any"},
                  {"src": "/icon-512.png", "sizes": "512x512", "type": "image/png", "purpose": "any"},
                  {"src": "/icon-maskable-192.png", "sizes": "192x192", "type": "image/png", "purpose": "maskable"},
                  {"src": "/icon-maskable-512.png", "sizes": "512x512", "type": "image/png", "purpose": "maskable"}]},
        ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    cl = (RAIZ / "ferramentas/classclavis/web/head.html").read_text(encoding="utf-8")
    cl = cl.replace("ClassClavis", "ClassTilpass").replace(
        "Licenças, autorizações e acesso seguro do Ecossistema Digital de Aprendizagem Class.", desc)
    (web / "head.html").write_text(cl, encoding="utf-8")
    for f in ("tokens.css", "tokens.json"):
        t = (RAIZ / "ferramentas/classclavis/tokens" / f).read_text(encoding="utf-8")
        t = (t.replace("ClassClavis", "ClassTilpass").replace("Clavis", "Tilpass")
              .replace("a única área acesa (painel, núcleo)", "a única área acesa (a peça de quebra-cabeça)")
              .replace("objetos: a chave", "objetos de outras marcas; não entra no símbolo do ClassTilpass"))
        (SAI / "tokens" / f).write_text(t, encoding="utf-8")
    print("pacote em", SAI.relative_to(RAIZ))


if __name__ == "__main__":
    main()
