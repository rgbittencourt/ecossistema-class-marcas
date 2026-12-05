"""Renderiza as pranchas dos canvas (.dc.html em pranchas/fonte/) como PNG em pranchas/<grupo>/.

Uso (na raiz do repositório):  python -I fonte/pranchas.py
Precisa do Microsoft Edge instalado. As imagens que o canvas guarda como /_blob/<id>
são trocadas pelos ícones locais de ecossistema/.
"""
import json
import re
import subprocess
import tempfile
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
EDGE = r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
BLOBS = {  # imagem no canvas "Marcas — Ecossistema Class" → ícone local
    "1946fde170a5f4f7688a1db635e863ee": "classauthor",
    "8b9c6f8cdc6fb1a15414fc1833b5a8a8": "classatelier",
    "6610f8e9e9e0919f9aabc5c4ae31158e": "classacervo",
    "35ee1f8e0af19062f8fa8ea5f73461aa": "classgradus",
    "c20da1a8d9d5c6497d87d0fcb971e580": "classnotlibro",
    "9bc64d5fcef3aea6509bf48b10142349": "classelenchos",
    "68b73c45696e46cfb4032061ea5f1e6a": "classsaga",
    "971628bb8024904698c271f3fbafe26d": "classpuente",
    "791bbf4e2edeb62251053eb1cad06ca9": "classclavis",
    "b662c368b4911fef07e9e9b3f5af1053": "classatrium",
    "05c2c218e846c68553145011180faa3d": "classtilpass",  # sem imagem no canvas: referência local
}
NOMES = {"Main": "1-principal", "Versoes": "2-versoes", "Favicon": "3-favicon-e-icones", "Paleta": "4-cores-e-tipografia"}


def blob_local(m):
    fid = BLOBS.get(m.group(1))
    if not fid:
        raise SystemExit(f"imagem do canvas sem correspondente local: {m.group(1)}")
    return (RAIZ / "ecossistema" / fid / f"{fid}-icone.svg").as_uri()


def main():
    tmp = Path(tempfile.mkdtemp())
    for fonte in sorted((RAIZ / "pranchas" / "fonte").glob("*.dc.html")):
        grupo, nome = fonte.stem.removesuffix(".dc").split("-", 1)
        src = fonte.read_text(encoding="utf-8")
        prev = json.loads(re.search(r"data-props='([^']*)'", src).group(1).replace("&amp;", "&"))["$preview"]
        helmet = re.search(r"<helmet>(.*?)</helmet>", src, re.S).group(1)
        corpo = re.search(r"</helmet>(.*?)</x-dc>", src, re.S).group(1)
        corpo = re.sub(r"/_blob/([0-9a-f]{32})", blob_local, corpo)
        html = tmp / f"{fonte.stem}.html"
        html.write_text(f'<!doctype html><html lang="pt-BR"><head><meta charset="utf-8">{helmet}'
                        f'<style>html,body{{margin:0;overflow:hidden}}</style></head><body>{corpo}</body></html>', encoding="utf-8")
        saida = RAIZ / "pranchas" / grupo / f"{grupo}-{NOMES.get(nome, nome)}.png"
        saida.parent.mkdir(parents=True, exist_ok=True)
        shot = tmp / "shot.png"
        subprocess.run([EDGE, "--headless", "--disable-gpu", "--hide-scrollbars", "--allow-file-access-from-files",
                        f"--window-size={prev['width']},{prev['height']}", "--virtual-time-budget=5000",
                        f"--screenshot={shot}", html.as_uri()], check=True, capture_output=True)
        saida.write_bytes(shot.read_bytes())
        print(f"{saida.relative_to(RAIZ)}  {prev['width']}×{prev['height']}")


if __name__ == "__main__":
    main()
