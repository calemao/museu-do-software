#!/usr/bin/env python3
"""Gera os arquivos da marca do Museu do Software (logotipo e símbolo) em SVG e PNG.

Uso: python scripts/gerar_marca.py
Saída: entregas/empreendedorismo/marca/

As letras são convertidas em contornos (paths) a partir das fontes do próprio app
(app/public/fonts), por isso os SVGs não dependem de fontes instaladas. O símbolo
repete a geometria de app/public/icons/icon.svg: moldura com cantos arredondados,
chaves em JetBrains Mono 800 e o cursor âmbar no meio.

Dependências: fonttools, brotli, uharfbuzz (pip) e rsvg-convert (librsvg) para os PNGs.
"""
import io
import subprocess
from pathlib import Path

import uharfbuzz as hb
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
from fontTools.ttLib import TTFont
from fontTools.varLib import instancer

RAIZ = Path(__file__).resolve().parent.parent
FONTES = RAIZ / "app" / "public" / "fonts"
SAIDA = RAIZ / "entregas" / "empreendedorismo" / "marca"

VARIANTES = {
    # nome: (fundo, moldura e chaves, cursor, texto, destaque "Software")
    "escuro": ("#0a0e13", "#65dcc5", "#ffb86b", "#e8eef2", "#65dcc5"),
    "claro": ("#f3f0ea", "#2f6a62", "#8e5b26", "#23262b", "#2f6a62"),
    "monocromatico-preto": (None, "#000000", "#000000", "#000000", "#000000"),
    "monocromatico-branco": (None, "#ffffff", "#ffffff", "#ffffff", "#ffffff"),
}


class Fonte:
    """Fonte variável fixada num peso, com moldagem de texto pelo HarfBuzz."""

    def __init__(self, arquivo: str, peso: int):
        ttf = TTFont(FONTES / arquivo)
        eixos = {a.axisTag: a.defaultValue for a in ttf["fvar"].axes}
        eixos["wght"] = peso
        ttf = instancer.instantiateVariableFont(ttf, eixos)
        ttf.flavor = None
        dados = io.BytesIO()
        ttf.save(dados)
        self.ttf = TTFont(io.BytesIO(dados.getvalue()))
        self.upm = self.ttf["head"].unitsPerEm
        self.glifos = self.ttf.getGlyphSet()
        self.nomes = self.ttf.getGlyphOrder()
        self.hb = hb.Font(hb.Face(hb.Blob(dados.getvalue())))

    def texto(self, texto: str, x: float, base: float, tamanho: float) -> tuple[str, float]:
        """Devolve o path SVG do texto e a largura ocupada, em px."""
        buf = hb.Buffer()
        buf.add_str(texto)
        buf.guess_segment_properties()
        hb.shape(self.hb, buf, {"kern": True, "liga": True})
        escala = tamanho / self.upm
        caneta_x = 0.0
        partes = []
        for info, pos in zip(buf.glyph_infos, buf.glyph_positions):
            pen = SVGPathPen(self.glifos)
            t = (escala, 0, 0, -escala, x + (caneta_x + pos.x_offset) * escala, base - pos.y_offset * escala)
            self.glifos[self.nomes[info.codepoint]].draw(TransformPen(pen, t))
            partes.append(pen.getCommands())
            caneta_x += pos.x_advance
        return " ".join(p for p in partes if p), caneta_x * escala


def simbolo(mono: Fonte, ox: float, oy: float, k: float, cor: str, cursor: str) -> str:
    """Moldura, chaves e cursor de icon.svg (moldura de 46 x 26 unidades), na escala k."""
    abre, _ = mono.texto("{", 0, 0, 17 * k)
    fecha, _ = mono.texto("}", 0, 0, 17 * k)
    larg_chave = mono.hb.get_glyph_h_advance(mono.hb.get_nominal_glyph(ord("{"))) * 17 * k / mono.upm
    return (
        f'<rect x="{ox:.2f}" y="{oy:.2f}" width="{46 * k:.2f}" height="{26 * k:.2f}" '
        f'rx="{6 * k:.2f}" fill="none" stroke="{cor}" stroke-width="{2.5 * k:.2f}"/>'
        f'<path transform="translate({ox + 12 * k - larg_chave / 2:.2f} {oy + 19.5 * k:.2f})" fill="{cor}" d="{abre}"/>'
        f'<rect x="{ox + 20.5 * k:.2f}" y="{oy + 6.5 * k:.2f}" width="{5 * k:.2f}" height="{12 * k:.2f}" fill="{cursor}"/>'
        f'<path transform="translate({ox + 34 * k - larg_chave / 2:.2f} {oy + 19.5 * k:.2f})" fill="{cor}" d="{fecha}"/>'
    )


def logotipo(nome: str, cores, mono: Fonte, titulo: Fonte, titulo_negrito: Fonte) -> str:
    fundo, moldura, cursor, texto, destaque = cores
    k = 2.0                     # moldura de 92 x 52 px
    margem = 40 if fundo else 6
    tamanho = 46
    x_texto = margem + 46 * k + 26
    base = margem + 13 * k + tamanho * 0.34
    p1, l1 = titulo.texto("Museu do ", x_texto, base, tamanho)
    p2, l2 = titulo_negrito.texto("Software", x_texto + l1, base, tamanho)
    largura = x_texto + l1 + l2 + margem
    altura = 26 * k + 2 * margem
    corpo = [f'<rect width="{largura:.0f}" height="{altura:.0f}" rx="18" fill="{fundo}"/>'] if fundo else []
    corpo.append(simbolo(mono, margem, margem, k, moldura, cursor))
    corpo.append(f'<path fill="{texto}" d="{p1}"/><path fill="{destaque}" d="{p2}"/>')
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {largura:.0f} {altura:.0f}" '
            f'width="{largura:.0f}" height="{altura:.0f}" role="img" aria-label="Museu do Software">'
            f'<title>Museu do Software</title>{"".join(corpo)}</svg>\n')


def icone(mono: Fonte, fundo: str, cor: str, cursor: str) -> str:
    """Símbolo isolado em quadrado de 64 unidades, como o ícone do aplicativo."""
    return ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64" width="512" height="512" role="img" '
            'aria-label="Museu do Software"><title>Museu do Software</title>'
            f'<rect width="64" height="64" rx="14" fill="{fundo}"/>{simbolo(mono, 9, 19, 1.0, cor, cursor)}</svg>\n')


def png(svg: Path, largura: int, destino: Path) -> None:
    subprocess.run(["rsvg-convert", "-w", str(largura), "-o", str(destino), str(svg)], check=True)


def main() -> None:
    SAIDA.mkdir(parents=True, exist_ok=True)
    mono = Fonte("jetbrains-mono-latin-wght-normal.woff2", 800)
    titulo = Fonte("fraunces-latin-wght-normal.woff2", 400)
    titulo_negrito = Fonte("fraunces-latin-wght-normal.woff2", 700)

    for nome, cores in VARIANTES.items():
        svg = SAIDA / f"logo-{nome}.svg"
        svg.write_text(logotipo(nome, cores, mono, titulo, titulo_negrito), encoding="utf-8")
        for largura in (600, 1200):
            png(svg, largura, SAIDA / f"logo-{nome}-{largura}.png")

    for nome, (fundo, cor, cursor) in {
        "escuro": ("#0a0e13", "#65dcc5", "#ffb86b"),
        "claro": ("#f3f0ea", "#2f6a62", "#8e5b26"),
    }.items():
        svg = SAIDA / f"simbolo-{nome}.svg"
        svg.write_text(icone(mono, fundo, cor, cursor), encoding="utf-8")
        for lado in (192, 512, 1024):
            png(svg, lado, SAIDA / f"simbolo-{nome}-{lado}.png")

    print("marca gerada em", SAIDA.relative_to(RAIZ))


if __name__ == "__main__":
    main()
