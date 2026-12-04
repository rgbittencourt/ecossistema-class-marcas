"""Gera as artes do cartão NFC de acesso ao Ecossistema Class (modelos A e B).

Uso (na raiz do repositório):  python -I fonte/cartoes.py
Precisa do Microsoft Edge instalado e de internet (as fontes vêm do Google Fonts).

Lê as artes do canvas em cartoes/fonte/*.dc.html e grava em cartoes/ecossistema-class/:
  - <modelo>-<lado>.png          tamanho final (85,6 × 54 mm) a 300 dpi
  - <modelo>-<lado>-sangria.png  com 2 mm de sangria (89,6 × 58 mm) a 300 dpi
  - cartao-ecossistema-class-grafica.pdf  as 4 faces com sangria, uma por página
As imagens que o canvas guarda como /_blob/<id> são trocadas pelos arquivos locais.
"""
import re
import subprocess
import tempfile
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
EDGE = r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
FONTE = RAIZ / "cartoes" / "fonte"
SAIDA = RAIZ / "cartoes" / "ecossistema-class"
BLOBS = {
    "541bf97f6b34c0163a6a73f6900bd522": FONTE / "ifsc-campus-florianopolis-continente.png",
    "6a1eb1ddb89d7e91047818107ff6505f": RAIZ / "ecossistema" / "ecossistema-class-assinatura-negativa.svg",
}
W, H, S = 324, 204, 7.5          # cartão em px CSS (96 px/pol); sangria de 2 mm ≈ 7,5 px
ESCALA = 300 / 96                # 300 dpi
# Fundo de cada face e, nos versos, a faixa de três cores que sangra pela borda de baixo.
FACES = {
    "modelo-a-frente": ("#14213D", None),
    "modelo-a-verso": ("#FBF6EC", ("#14213D", "#E76F51", "#F4B942")),
    "modelo-b-frente": ("#1C1B19", None),
    "modelo-b-verso": ("#F5F3EF", ("#34322E", "#8C8881", "#D9A15E")),
}


def blob_local(m):
    arq = BLOBS.get(m.group(1))
    if not arq:
        raise SystemExit(f"imagem do canvas sem correspondente local: {m.group(1)}")
    return arq.as_uri()


def ler(face):
    src = (FONTE / f"{face}.dc.html").read_text(encoding="utf-8")
    helmet = re.search(r"<helmet>(.*?)</helmet>", src, re.S).group(1)
    corpo = re.search(r"</helmet>(.*?)</x-dc>", src, re.S).group(1)
    return helmet, re.sub(r"/_blob/([0-9a-f]{32})", blob_local, corpo)


def com_sangria(face, corpo):
    fundo, faixa = FACES[face]
    tiras = ""
    if faixa:
        t = W / 3
        tiras = (f'<div style="position:absolute;left:0;right:0;bottom:0;height:{S + 6}px;display:flex">'
                 f'<span style="width:{S + t}px;background:{faixa[0]}"></span>'
                 f'<span style="width:{t}px;background:{faixa[1]}"></span>'
                 f'<span style="flex:1;background:{faixa[2]}"></span></div>')
    return (f'<div class="pag" style="width:{W + 2 * S}px;height:{H + 2 * S}px;position:relative;overflow:hidden;background:{fundo}">'
            f'{tiras}<div style="position:absolute;left:{S}px;top:{S}px;width:{W}px;height:{H}px">{corpo}</div></div>')


def pagina(helmet, corpo, extra=""):
    return (f'<!doctype html><html lang="pt-BR"><head><meta charset="utf-8">{helmet}'
            f'<style>html,body{{margin:0;overflow:hidden}}{extra}</style></head><body>{corpo}</body></html>')


def edge(*args):
    subprocess.run([EDGE, "--headless", "--disable-gpu", "--hide-scrollbars", "--allow-file-access-from-files",
                    "--virtual-time-budget=8000", *args], check=True, capture_output=True)


def main():
    tmp = Path(tempfile.mkdtemp())
    SAIDA.mkdir(parents=True, exist_ok=True)
    paginas, helmets = [], []
    for face in FACES:
        helmet, corpo = ler(face)
        helmets.append(helmet)
        for sufixo, html, (w, h) in (("", corpo, (W, H)),
                                     ("-sangria", com_sangria(face, corpo), (W + 2 * S, H + 2 * S))):
            arq = tmp / f"{face}{sufixo}.html"
            arq.write_text(pagina(helmet, html), encoding="utf-8")
            shot = tmp / "shot.png"
            edge(f"--force-device-scale-factor={ESCALA}", f"--window-size={int(w)},{int(h)}",
                 f"--screenshot={shot}", arq.as_uri())
            destino = SAIDA / f"{face}{sufixo}.png"
            destino.write_bytes(shot.read_bytes())
            print(destino.relative_to(RAIZ))
        paginas.append(com_sangria(face, corpo))
    # PDF para a gráfica: uma face com sangria por página, texto e ícones em vetor.
    links = "".join(dict.fromkeys(re.findall(r"<link[^>]*>", "".join(helmets))))
    pdf_html = tmp / "grafica.html"
    pdf_html.write_text(pagina(links, "".join(paginas),
                               f"@page{{size:{W + 2 * S}px {H + 2 * S}px;margin:0}}"
                               ".pag{break-after:page}.pag:last-child{break-after:auto}"
                               "html,body{overflow:visible}*{-webkit-print-color-adjust:exact;print-color-adjust:exact}"),
                        encoding="utf-8")
    pdf = SAIDA / "cartao-ecossistema-class-grafica.pdf"
    edge("--no-pdf-header-footer", f"--print-to-pdf={pdf}", pdf_html.as_uri())
    print(pdf.relative_to(RAIZ))


if __name__ == "__main__":
    main()
