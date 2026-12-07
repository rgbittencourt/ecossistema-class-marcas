"""Gera as marcas de TODAS as ferramentas do Ecossistema Class para o pacote do ClassAtrium.

Uso:  python -I fonte/ecossistema.py <pasta-das-fontes> <pasta-de-saida>
Saída: <saida>/<id>/<id>-icone.svg, -simbolo.svg, -logo-horizontal.svg (nome em contornos),
       <saida>/ecossistema-class-assinatura(.svg|-negativa.svg), ecossistema-familia.svg,
       <saida>/ecossistema.json (catálogo para o portal).
Os desenhos das oito primeiras ferramentas vêm do canvas "Marcas — Ecossistema Class";
ClassClavis e ClassAtrium vêm dos SVGs de símbolo das pastas classclavis/ e classatrium/.
"""
import json
import re
import sys
from pathlib import Path

AQUI = Path(__file__).resolve().parent
sys.path.insert(0, str(AQUI))
import contornos  # noqa: E402

N, C, T, Y, K = "#14213D", "#E76F51", "#BF4C34", "#F4B942", "#FFF8ED"
ARCO = '<path d="M16 88V44A32 32 0 0 1 80 44V88Z" fill="#14213D"></path>'
RAIZ = AQUI.parent.parent  # pasta que contém classclavis/ e classatrium/
if not (RAIZ / "classclavis").exists() and (RAIZ / "ecossistema" / "classclavis").exists():
    RAIZ = RAIZ / "ecossistema"  # estrutura deste repositório (ecossistema/<id>/<id>-simbolo.svg)


def interno(svg_path):
    s = Path(svg_path).read_text(encoding="utf-8")
    return re.sub(r"^\s*<svg[^>]*>|</svg>\s*$", "", s.strip()).strip()


DESENHOS = {
    "classauthor": ARCO + '<path d="M48 12V88M16 52H80" stroke="#fff8ed" stroke-width="3"></path><path d="M48 52H80V88H48Z" fill="#e76f51"></path><g transform="translate(52 44) rotate(35) scale(0.78)"><g fill="#fff8ed" stroke="#fff8ed" stroke-width="7" stroke-linejoin="round"><rect x="-7" y="-44" width="14" height="58" rx="5"></rect><path d="M-6.5 14H6.5L4.5 23H-4.5Z"></path><path d="M-4.5 22C-10 30 -8 38 0 48C8 38 10 30 4.5 22Z"></path></g><g stroke="#14213d" stroke-width="1.8" stroke-linejoin="round"><rect x="-7" y="-44" width="14" height="58" rx="5" fill="#f4b942"></rect><rect x="-7" y="-31" width="14" height="5" fill="#e76f51"></rect><path d="M-6.5 14H6.5L4.5 23H-4.5Z" fill="#14213d"></path><path d="M-4.5 22C-10 30 -8 38 0 48C8 38 10 30 4.5 22Z" fill="#fff8ed"></path></g><path d="M0 33.5V47" stroke="#14213d" stroke-width="2" stroke-linecap="round"></path><circle cx="0" cy="31" r="2.4" fill="#14213d"></circle></g>',
    "classatelier": ARCO + '<path d="M48 12V88M16 52H80" stroke="#fff8ed" stroke-width="4"></path><path d="M48 52H80V88H48Z" fill="#e76f51"></path>',
    "classacervo": ARCO + '<path d="M16 50H80M16 69H80" stroke="#fff8ed" stroke-width="4"></path><path d="M16 50H80V69H16Z" fill="#e76f51"></path><path d="M40 59.5H56" stroke="#fff8ed" stroke-width="4" stroke-linecap="round"></path><path d="M42 36H54M42 79H54" stroke="#fff8ed" stroke-width="4" stroke-linecap="round"></path>',
    "classnotlibro": ARCO + '<circle cx="24" cy="40" r="3" fill="#fff8ed"></circle><circle cx="24" cy="52" r="3" fill="#fff8ed"></circle><circle cx="24" cy="64" r="3" fill="#fff8ed"></circle><circle cx="24" cy="76" r="3" fill="#fff8ed"></circle><rect x="31" y="50" width="28" height="11" rx="2" fill="#f4b942"></rect><path d="M33 43H72" stroke="#fff8ed" stroke-width="3" stroke-linecap="round"></path><path d="M33 55H72" stroke="#fff8ed" stroke-width="3" stroke-linecap="round"></path><path d="M33 67H72" stroke="#fff8ed" stroke-width="3" stroke-linecap="round"></path><path d="M33 79H72" stroke="#fff8ed" stroke-width="3" stroke-linecap="round"></path><g transform="rotate(-8 67 75)"><path d="M56 64H78V80L72 86H56Z" fill="#e76f51"></path><path d="M78 80H72V86Z" fill="#fff8ed" opacity="0.55"></path></g>',
    "classelenchos": ARCO + '<path d="M48 12V88M16 52H80" stroke="#fff8ed" stroke-width="4"></path><path d="M48 52H80V88H48Z" fill="#e76f51"></path><path d="M57.8 62.04a6.2 6.2 0 1 1 8.68 5.58c-1.86 0.93 -2.48 2.17 -2.48 4.34v1.86" fill="none" stroke="#fff8ed" stroke-width="3.6" stroke-linecap="round" stroke-linejoin="round"></path><circle cx="64" cy="81" r="2.3" fill="#fff8ed"></circle>',
    "classtilpass": ARCO + '<path d="M48 12V88M16 52H80" stroke="#fff8ed" stroke-width="4"></path><path d="M50 54H58.5C60.5 54 61 52 59.8 50.4C57.6 47.6 59.4 42.5 64 42.5C68.6 42.5 70.4 47.6 68.2 50.4C67 52 67.5 54 69.5 54H80V88H50V76.5C50 74.5 48 74 46.4 75.2C43.6 77.4 38.5 75.6 38.5 71C38.5 66.4 43.6 64.6 46.4 66.8C48 68 50 67.5 50 65.5Z" fill="#e76f51"></path><path d="M50 88V76.5C50 74.5 48 74 46.4 75.2C43.6 77.4 38.5 75.6 38.5 71C38.5 66.4 43.6 64.6 46.4 66.8C48 68 50 67.5 50 65.5V54H58.5C60.5 54 61 52 59.8 50.4C57.6 47.6 59.4 42.5 64 42.5C68.6 42.5 70.4 47.6 68.2 50.4C67 52 67.5 54 69.5 54H80" fill="none" stroke="#fff8ed" stroke-width="3.5" stroke-linejoin="round"></path>',
    "classgradus": ARCO + '<path d="M58 50H80V88H58Z" fill="#e76f51"></path><path d="M16 74H37V62H58V50H80" fill="none" stroke="#fff8ed" stroke-width="4" stroke-linejoin="round"></path><path d="M37 74V88M58 62V88" stroke="#fff8ed" stroke-width="4"></path>',
    "classsaga": ARCO + '<rect x="27" y="62" width="10" height="18" fill="#fff8ed"></rect><rect x="43" y="50" width="10" height="30" fill="#fff8ed"></rect><rect x="59" y="38" width="10" height="42" fill="#e76f51"></rect><path d="M24 80H72" stroke="#fff8ed" stroke-width="3" stroke-linecap="round"></path><path d="M32 54L48 42L64 30" fill="none" stroke="#fff8ed" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"></path><circle cx="32" cy="54" r="3.5" fill="#fff8ed"></circle><circle cx="48" cy="42" r="3.5" fill="#fff8ed"></circle><circle cx="64" cy="30" r="3.5" fill="#e76f51"></circle>',
    "classpuente": '<path d="M20 50A28 28 0 0 1 76 50" fill="none" stroke="#14213D" stroke-width="6" stroke-linecap="round"></path><path d="M34 29.5V50" stroke="#14213D" stroke-width="3"></path><path d="M48 22V50" stroke="#14213D" stroke-width="3"></path><path d="M62 29.5V50" stroke="#14213D" stroke-width="3"></path><path d="M10 58H86V88H72V80A24 24 0 0 0 24 80V88H10Z" fill="#14213D"></path><rect x="10" y="50" width="76" height="9" rx="2" fill="#e76f51"></rect>',
    "classclavis": interno(RAIZ / "classclavis" / "classclavis-simbolo.svg"),  # noqa
    "classatrium": interno(RAIZ / "classatrium" / "classatrium-simbolo.svg"),
}

# Ordem: entrada e acesso, depois o ciclo do trabalho docente (como no documento de nomes).
FERRAMENTAS = [
    ("classatrium", "Class", "Atrium", "latim", "átrio, pátio de entrada", "Portal de entrada: identifica o usuário e mostra só as ferramentas, aulas e recursos autorizados", "Portal", "em-implantacao"),
    ("classclavis", "Class", "Clavis", "latim", "chave", "Licenças, autorizações, integridade e acesso seguro às ferramentas", "Licenças e acesso", "em-implantacao"),
    ("classauthor", "Class", "Author", "inglês", "autor", "Geração de aulas com IA a partir de um briefing", "Geração de aulas", "em-uso"),
    ("classatelier", "Class", "Atelier", "francês", "ateliê, oficina", "Edição de aulas, slides, atividades e visualização", "Editor de aulas", "em-uso"),
    ("classacervo", "Class", "Acervo", "português", "acervo, coleção", "Repositório no GitHub, diretórios e publicação no GitHub Pages", "Repositório e publicação", "em-uso"),
    ("classnotlibro", "Class", "Notlibro", "esperanto", "caderno de notas", "Cadernos de anotações dos alunos", "Cadernos de anotações", "em-implantacao"),
    ("classtilpass", "Class", "Tilpass", "norueguês", "adaptar (tilpasse)", "Adaptação de materiais, atividades e avaliações já existentes por barreira de aprendizagem, com fonte para cada mudança", "Adaptação", "em-planejamento"),
    ("classelenchos", "Class", "Elenchos", "grego antigo", "exame socrático", "Avaliações, rubricas e correção assistida", "Avaliações", "projeto-definido"),
    ("classgradus", "Class", "Gradus", "latim", "degrau, passo, grau", "Controle de notas e publicação no Moodle (via ClassPuente)", "Notas", "projeto-definido"),
    ("classsaga", "Class", "Saga", "nórdico antigo / islandês", "narrativa", "Relatórios de aluno, turma e gestão", "Relatórios", "em-implantacao"),
    ("classpuente", "Class", "Puente", "espanhol", "ponte", "Integrações internas e externas; único caminho para o Moodle, inclusive LTI", "Integrações", "em-implantacao"),
]
STATUS = {"em-uso": "Em uso", "em-implantacao": "Em implantação", "projeto-definido": "Projeto definido", "em-planejamento": "Em planejamento"}

SANS = {"font-family": "DM Sans", "font-weight": "800", "letter-spacing": "-0.04em"}
SERIF = {"font-family": "Newsreader", "font-style": "italic", "font-weight": "400"}
MONO = {"font-family": "DM Mono", "font-weight": "400"}


def texto(pasta, trechos, x, y, tamanho, ancora="start"):
    """trechos: [(texto, estilo, cor)] → (svg <g> em contornos, largura)."""
    moldados = []
    for t, est, cor in trechos:
        e = {**est, "font-size": str(tamanho)}
        moldados.append((contornos.moldar(pasta, t, e), cor))
    total = sum(m[1] for m, _ in moldados)
    x0 = x - total / 2 if ancora == "middle" else x
    partes, cursor = [], x0
    for (glifos, avanco, fonte, escala), cor in moldados:
        pen = contornos.SVGPathPen(None, ntos=lambda v: f"{v:.2f}".rstrip("0").rstrip("."))
        for gid, gx, gy in glifos:
            tp = contornos.TransformPen(pen, (escala, 0, 0, -escala, cursor + gx, y - gy))
            fonte.draw_glyph_with_pen(gid, tp)
        partes.append(f'<path d="{pen.getCommands()}" fill="{cor}"></path>')
        cursor += avanco
    return "<g>" + "".join(partes) + "</g>", total


def abre(vb, rotulo):
    return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{vb}" role="img" aria-label="{rotulo}">'


def icone(desenho):
    return f'<rect x="4" y="4" width="120" height="120" rx="28" fill="{K}"></rect><g transform="translate(17.07 17.07) scale(1.0667)">{desenho}</g>'


def main():
    fontes, saida = sys.argv[1], Path(sys.argv[2])
    saida.mkdir(parents=True, exist_ok=True)
    catalogo = []
    for ordem, (fid, pre, nome, idioma, signif, funcao, subtitulo, status) in enumerate(FERRAMENTAS, 1):
        d = saida / fid
        d.mkdir(exist_ok=True)
        desenho = DESENHOS[fid]
        rot = f"{pre}{nome}"
        (d / f"{fid}-icone.svg").write_text(abre("0 0 128 128", f"Marca do {rot}") + icone(desenho) + "</svg>", encoding="utf-8")
        (d / f"{fid}-simbolo.svg").write_text(abre("8 10 80 80", f"Símbolo do {rot}") + desenho + "</svg>", encoding="utf-8")
        g, larg = texto(fontes, [(pre, SANS, N), (nome, SERIF, T)], 116, 86, 64)
        w = round(116 + larg + 10)
        logo = abre(f"0 0 {w} 128", rot) + f'<svg x="0" y="8" width="112" height="112" viewBox="8 10 80 80">{desenho}</svg>' + g + "</svg>"
        (d / f"{fid}-logo-horizontal.svg").write_text(logo, encoding="utf-8")
        (d / "_largura.txt").write_text(str(w), encoding="utf-8")
        base = f"ecossistema/{fid}/{fid}"
        catalogo.append({
            "id": fid, "ordem": ordem, "nome": rot, "prefixo": pre, "palavra": nome,
            "subtitulo": subtitulo, "funcao": funcao, "idioma": idioma, "significado": signif,
            "status": status, "statusRotulo": STATUS[status],
            "arquivos": {
                "icone_svg": f"{base}-icone.svg", "icone_png_512": f"{base}-icone-512.png",
                "icone_png_192": f"{base}-icone-192.png", "icone_png_96": f"{base}-icone-96.png",
                "icone_png_48": f"{base}-icone-48.png", "simbolo_svg": f"{base}-simbolo.svg",
                "logo_horizontal_svg": f"{base}-logo-horizontal.svg", "logo_horizontal_png": f"{base}-logo-horizontal.png",
            },
        })

    # assinatura do ecossistema (como no título do canvas de marcas)
    for sufixo, c1, c2, fundo in (("", N, T, None), ("-negativa", K, C, N)):
        g, larg = texto(fontes, [("Ecossistema ", SANS, c1), ("Class", SERIF, c2)], 24, 92, 80)
        w = round(larg + 48)
        bg = f'<rect width="{w}" height="128" fill="{fundo}"></rect>' if fundo else ""
        (saida / f"ecossistema-class-assinatura{sufixo}.svg").write_text(abre(f"0 0 {w} 128", "Ecossistema Class") + bg + g + "</svg>", encoding="utf-8")

    # prancha da família: 6 × 2 ícones com nome e situação
    W, H = 1600, 1000
    partes = [abre(f"0 0 {W} {H}", "Marcas do Ecossistema Class"), f'<rect width="{W}" height="{H}" fill="#FBF6EC"></rect>']
    g, _ = texto(fontes, [("Ecossistema ", SANS, N), ("Class", SERIF, T)], 96, 150, 72)
    partes.append(g)
    g, _ = texto(fontes, [("FERRAMENTAS DO ECOSSISTEMA DIGITAL DE APRENDIZAGEM", {**MONO, "letter-spacing": "0.2em"}, "#5A6475")], 100, 200, 18)
    partes.append(g)
    for i, item in enumerate(catalogo):
        col, lin = i % 6, i // 6
        cx, top = 96 + col * 235 + 117, 270 + lin * 350
        partes.append(f'<svg x="{cx - 76}" y="{top}" width="152" height="152" viewBox="0 0 128 128">{icone(DESENHOS[item["id"]])}</svg>')
        g, _ = texto(fontes, [(item["prefixo"], SANS, N), (item["palavra"], SERIF, T)], cx, top + 205, 30, "middle")
        partes.append(g)
        g, _ = texto(fontes, [(item["subtitulo"].upper(), {**MONO, "letter-spacing": "0.1em"}, "#4A5263")], cx, top + 237, 12, "middle")
        partes.append(g)
    partes.append("</svg>")
    (saida / "ecossistema-familia.svg").write_text("".join(partes), encoding="utf-8")

    (saida / "ecossistema.json").write_text(json.dumps({
        "ecossistema": "Ecossistema Digital de Aprendizagem Class",
        "desenvolvimento": "INOVALAB · IFSC Campus Florianópolis-Continente",
        "atualizado": "2026-12-05",
        "cores": {"marinho": N, "coral": C, "coralTexto": T, "amarelo": Y, "creme": K, "papel": "#FBF6EC"},
        "ferramentas": catalogo,
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"{len(catalogo)} ferramentas geradas em {saida}")


if __name__ == "__main__":
    main()
