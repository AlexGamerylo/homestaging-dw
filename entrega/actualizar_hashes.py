"""Cambia los hashes de commits del repositorio de trabajo por los del repositorio de entrega.

Uso: python actualizar_hashes.py <repo-de-entrega> <archivo-mapa-salida>

git filter-repo deja en .git/filter-repo/commit-map la equivalencia "hash viejo → hash nuevo".
Este script:
1. Reemplaza los hashes viejos que aparezcan en 05-documentacion/registro-diario/*.md.
2. Escribe un mapa legible (hash viejo, hash nuevo, autor, mensaje) para que cada integrante
   actualice los hashes que citó en su bitácora final en Word.
"""
import re
import subprocess
import sys
from pathlib import Path

repo = Path(sys.argv[1]).resolve()
salida = Path(sys.argv[2]).resolve()
ceros = "0" * 40

pares = {}
for linea in (repo / ".git" / "filter-repo" / "commit-map").read_text().splitlines()[1:]:
    viejo, nuevo = linea.split()
    if nuevo != ceros:  # los commits que solo tocaban archivos internos desaparecen
        pares[viejo] = nuevo


def reemplazar(m):
    corto = m.group(0).lower()
    candidatos = [v for v in pares if v.startswith(corto)]
    if len(candidatos) == 1:
        return pares[candidatos[0]][: len(corto)]
    return m.group(0)


cambiados = 0
for md in sorted((repo / "05-documentacion" / "registro-diario").glob("*.md")):
    texto = md.read_text(encoding="utf-8")
    nuevo = re.sub(r"\b[0-9a-f]{7,40}\b", reemplazar, texto)
    if nuevo != texto:
        md.write_text(nuevo, encoding="utf-8", newline="\n")
        cambiados += 1

filas = ["hash_trabajo\thash_entrega\tautor\tmensaje"]
for viejo, nuevo in pares.items():
    info = subprocess.run(["git", "-C", str(repo), "log", "-1", "--format=%an\t%s", nuevo],
                          capture_output=True, text=True, encoding="utf-8").stdout.strip()
    filas.append(f"{viejo[:7]}\t{nuevo[:7]}\t{info}")
salida.write_text("\n".join(filas) + "\n", encoding="utf-8")
print(f"Registros diarios actualizados: {cambiados}. Mapa de commits: {salida}")
