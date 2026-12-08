"""Revisa que el repositorio de entrega solo tenga lo que debe ver la docente.

Uso: python verificar_entrega.py <carpeta-del-repo-de-entrega>

- ERROR: archivos o textos de uso interno del equipo (instrucciones, configuración de
  asistentes, firmas automáticas en commits, contraseñas). La entrega no se sube.
- AVISO: palabras que conviene revisar a mano. Pueden estar bien (por ejemplo, el enunciado
  permite datos sintéticos) y no bloquean la entrega.
"""
import re
import subprocess
import sys
import zipfile
from pathlib import Path

ARCHIVOS_PROHIBIDOS = re.compile(
    r"(^|/)(AGENTS\.md|CLAUDE\.md|GEMINI\.md|PROMPT_INICIAL\.md|INSTRUCCIONES\.md|"
    r"copilot-instructions\.md|\.env|kettle\.properties)$|(^|/)(\.githooks|\.github|docs|dev|equipo)/",
    re.IGNORECASE,
)
TEXTO_ERROR = re.compile(
    r"AGENTS\.md|INSTRUCCIONES\.md|PROMPT_INICIAL|Claude|ChatGPT|OpenAI|Anthropic|Copilot|"
    r"Gemini|Codex|Co-Authored-By|Generated with|modo tutor|asistente de IA|"
    r"<password>Encrypted",
    re.IGNORECASE,
)
TEXTO_AVISO = re.compile(r"\bIA\b|\bAI\b|inteligencia artificial|\bprompt\b|\bLLM\b")
EXT_TEXTO = {".md", ".txt", ".sql", ".py", ".js", ".jsx", ".ts", ".tsx", ".json", ".csv",
             ".ktr", ".kjb", ".ps1", ".html", ".css", ".yml", ".yaml", ".example", ""}
EXT_OFFICE = {".docx", ".xlsx", ".pptx"}


def texto_office(ruta):
    partes = []
    with zipfile.ZipFile(ruta) as z:
        for n in z.namelist():
            if n.endswith(".xml") and ("word/" in n or "xl/" in n or "ppt/" in n or n.startswith("docProps/")):
                partes.append(re.sub(r"<[^>]+>", " ", z.read(n).decode("utf-8", "ignore")))
    return " ".join(partes)


def revisar(repo):
    errores, avisos = [], []
    archivos = subprocess.run(["git", "-C", str(repo), "ls-files"], capture_output=True,
                              text=True, encoding="utf-8", check=True).stdout.splitlines()
    for rel in archivos:
        if ARCHIVOS_PROHIBIDOS.search(rel):
            errores.append(f"archivo interno: {rel}")
            continue
        ruta = repo / rel
        ext = ruta.suffix.lower()
        try:
            if ext in EXT_OFFICE:
                contenido = texto_office(ruta)
            elif ext in EXT_TEXTO:
                contenido = ruta.read_text(encoding="utf-8", errors="ignore")
            else:
                continue
        except Exception as e:  # archivo dañado o ilegible
            avisos.append(f"no se pudo leer {rel}: {e}")
            continue
        for i, linea in enumerate(contenido.splitlines() or [contenido], 1):
            if m := TEXTO_ERROR.search(linea):
                errores.append(f"{rel}:{i}: '{m.group(0)}'")
            elif m := TEXTO_AVISO.search(linea):
                avisos.append(f"{rel}:{i}: '{m.group(0)}' -> {linea.strip()[:100]}")

    log = subprocess.run(["git", "-C", str(repo), "log", "--format=%h%x09%an%x09%B%x00"],
                         capture_output=True, text=True, encoding="utf-8", check=True).stdout
    for commit in filter(None, (c.strip() for c in log.split("\x00"))):
        if TEXTO_ERROR.search(commit):
            errores.append(f"mensaje de commit: {commit.splitlines()[0]}")
    return errores, avisos


def main():
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    if len(sys.argv) != 2:
        print(__doc__)
        sys.exit(2)
    errores, avisos = revisar(Path(sys.argv[1]).resolve())
    for a in avisos:
        print("AVISO  ", a)
    for e in errores:
        print("ERROR  ", e)
    print(f"\n{len(errores)} errores, {len(avisos)} avisos.")
    sys.exit(1 if errores else 0)


if __name__ == "__main__":
    main()
