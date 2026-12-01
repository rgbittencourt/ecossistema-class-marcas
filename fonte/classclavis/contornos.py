"""Converte os <text> dos SVGs do ClassClavis em contornos (<path>), sem depender de fontes.

Uso:  python -I contornos.py <pasta-das-fontes> <entrada.svg> <saida.svg> [<entrada> <saida> ...]

Fontes esperadas na pasta (Google Fonts, OFL):
  DMSans.ttf (variável opsz,wght) · Newsreader-Italic.ttf (variável) · DMMono-Regular.ttf
Imita o navegador com as fontes do Google Fonts: kerning ligado, opsz no valor padrão,
letter-spacing somado depois de cada caractere (inclusive o último, como o navegador).
"""
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

import uharfbuzz as hb
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
from fontTools.ttLib import TTFont

FONTES = {}


def carregar(pasta, arquivo):
    if arquivo not in FONTES:
        caminho = Path(pasta) / arquivo
        dados = caminho.read_bytes()
        tt = TTFont(caminho)
        eixos = {a.axisTag: (a.minValue, a.maxValue, a.defaultValue) for a in tt["fvar"].axes} if "fvar" in tt else {}
        FONTES[arquivo] = (hb.Face(dados), tt["head"].unitsPerEm, eixos)
    return FONTES[arquivo]


def escolher(familia):
    if "Newsreader" in familia:
        return "Newsreader-Italic.ttf"
    if "DM Mono" in familia:
        return "DMMono-Regular.ttf"
    return "DMSans.ttf"


def espacamento(valor, tamanho):
    if not valor:
        return 0.0
    if valor.endswith("em"):
        return float(valor[:-2]) * tamanho
    return float(valor.replace("px", ""))


def moldar(pasta, trecho, estilo):
    """Devolve (lista de (gid, x, y), avanço total em px, font hb, escala)."""
    tamanho = float(estilo["font-size"])
    arquivo = escolher(estilo.get("font-family", ""))
    face, upem, eixos = carregar(pasta, arquivo)
    fonte = hb.Font(face)
    var = {}
    if "wght" in eixos:
        lo, hi, _ = eixos["wght"]
        var["wght"] = min(max(float(estilo.get("font-weight", 400)), lo), hi)
    if "opsz" in eixos:
        # o Google Fonts (css2 sem eixo opsz) entrega a instância padrão: seguimos o mesmo
        var["opsz"] = eixos["opsz"][2]
    if var:
        fonte.set_variations(var)
    buf = hb.Buffer()
    buf.add_str(trecho)
    buf.guess_segment_properties()
    hb.shape(fonte, buf, {"kern": True})
    escala = tamanho / upem
    ls = espacamento(estilo.get("letter-spacing"), tamanho)
    glifos, x = [], 0.0
    for info, pos in zip(buf.glyph_infos, buf.glyph_positions):
        glifos.append((info.codepoint, x + pos.x_offset * escala, pos.y_offset * escala))
        x += pos.x_advance * escala + ls
    return glifos, x, fonte, escala


def converter_texto(pasta, el_txt):
    texto = ET.fromstring(el_txt)
    base = dict(texto.attrib)
    trechos = []
    if texto.text and texto.text.strip():
        trechos.append((texto.text, base))
    for ts in texto:
        estilo = {**base, **ts.attrib}
        trechos.append((ts.text or "", estilo))
        if ts.tail and ts.tail.strip():
            trechos.append((ts.tail, base))
    moldados = [(moldar(pasta, t, e), e) for t, e in trechos]
    total = sum(m[1] for m, _ in moldados)
    x0 = float(base.get("x", 0))
    y0 = float(base.get("y", 0))
    ancora = base.get("text-anchor", "start")
    if ancora == "middle":
        x0 -= total / 2
    elif ancora == "end":
        x0 -= total
    partes, cursor = [], x0
    for (glifos, avanco, fonte, escala), estilo in moldados:
        pen = SVGPathPen(None, ntos=lambda v: f"{v:.2f}".rstrip("0").rstrip("."))
        for gid, gx, gy in glifos:
            tp = TransformPen(pen, (escala, 0, 0, -escala, cursor + gx, y0 - gy))
            fonte.draw_glyph_with_pen(gid, tp)
        partes.append(f'<path d="{pen.getCommands()}" fill="{estilo.get("fill", "#000")}"></path>')
        cursor += avanco
    return "<g>" + "".join(partes) + "</g>"


def main():
    pasta, pares = sys.argv[1], sys.argv[2:]
    for ent, sai in zip(pares[::2], pares[1::2]):
        svg = Path(ent).read_text(encoding="utf-8")
        novo, n = re.subn(r"<text\b.*?</text>", lambda m: converter_texto(pasta, m.group(0)), svg, flags=re.S)
        Path(sai).write_text(novo, encoding="utf-8")
        print(f"{Path(sai).name}: {n} texto(s) convertido(s)")


if __name__ == "__main__":
    main()
