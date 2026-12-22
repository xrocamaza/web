#!/bin/bash
# ---------------------------------------------------------------------------
#  publica.sh — publica els canvis de la web a xavierrocamaza.org
#
#  Ús:
#      ./publica.sh                        (missatge automàtic amb la data)
#      ./publica.sh "afegida xerrada de Sevilla"
#      ./publica.sh --force "..."          (publica encara que hi hagi avisos)
#
#  Què fa, per ordre:
#      1. Es baixa els canvis que hagis fet des de github.com
#      2. Comprova que cap fitxer passi de 25 MiB (Cloudflare els rebutja)
#      3. Comprova que no hi hagi cap enllaç intern trencat
#      4. Et mostra què canviarà i t'ho fa confirmar
#      5. Commit i push. Cloudflare publica sol en mig minut.
# ---------------------------------------------------------------------------
set -uo pipefail

cd "$(dirname "$0")"

FORCE=0
if [ "${1:-}" = "--force" ]; then FORCE=1; shift; fi
MISSATGE="${1:-Actualització $(date '+%-d/%-m/%Y')}"

vermell() { printf '\033[31m%s\033[0m\n' "$1"; }
verd()    { printf '\033[32m%s\033[0m\n' "$1"; }
groc()    { printf '\033[33m%s\033[0m\n' "$1"; }

[ -f index.html ] && [ -d .git ] || {
  vermell "Aquest script s'ha d'executar des de la carpeta de la web."; exit 1; }

# -- 1. el repositori ha d'estar en un estat net ----------------------------
if [ -n "$(git ls-files --unmerged)" ]; then
  vermell "Hi ha un conflicte a mig resoldre d'una vegada anterior."
  groc "Mira'l amb:  git status"
  groc "Per tornar enrere i començar de nou:  git rebase --abort"
  exit 1
fi

# -- 2. res a fer? -----------------------------------------------------------
if [ -z "$(git status --porcelain)" ]; then
  echo "Cap canvi local. Miro si n'hi ha a GitHub…"
  git pull --rebase --quiet && verd "La web ja està al dia." || \
    vermell "No he pogut connectar amb GitHub."
  exit 0
fi

# -- 3. fitxers massa grossos per a Cloudflare -------------------------------
GROSSOS=$(find . -path ./.git -prune -o -type f -size +25M -print | sed 's|^\./||')
if [ -n "$GROSSOS" ]; then
  vermell "Aquests fitxers passen dels 25 MiB i Cloudflare els rebutjarà:"
  echo "$GROSSOS" | sed 's/^/   /'
  groc "Comprimeix-los amb Vista Prèvia (Exporta → Filtre Quartz → Reduce File Size)"
  groc "o, si tens ghostscript:"
  groc "   gs -sDEVICE=pdfwrite -dPDFSETTINGS=/ebook -dNOPAUSE -dQUIET -dBATCH \\"
  groc "      -sOutputFile=petit.pdf gran.pdf"
  [ "$FORCE" -eq 1 ] || exit 1
fi

# -- 4. enllaços interns trencats --------------------------------------------
TRENCATS=$(python3 - <<'PY'
import os, re, glob
arrel = os.getcwd()
hi_ha = set()
for r, d, fs in os.walk(arrel):
    d[:] = [x for x in d if x != '.git']
    for f in fs:
        hi_ha.add(os.path.relpath(os.path.join(r, f), arrel))
REF = re.compile(r'(?:href|src)="([^"]+)"')
for pagina in sorted(glob.glob(arrel + '/**/*.html', recursive=True)):
    base = os.path.relpath(os.path.dirname(pagina), arrel)
    for u in REF.findall(open(pagina, encoding='utf-8', errors='replace').read()):
        if u.startswith(('http', 'mailto:', '#', 'data:', '//')):
            continue
        u = u.split('#')[0].split('?')[0]
        if not u:
            continue
        destí = os.path.normpath(os.path.join('' if base == '.' else base, u))
        if destí not in hi_ha:
            print(f"   {os.path.relpath(pagina, arrel)}  →  {u}")
PY
)
if [ -n "$TRENCATS" ]; then
  vermell "Enllaços que apunten a fitxers que no existeixen:"
  echo "$TRENCATS"
  groc "Normalment és una errada al nom del PDF, o el PDF que encara no has copiat."
  [ "$FORCE" -eq 1 ] || { groc "Per publicar igualment:  ./publica.sh --force"; exit 1; }
fi

# -- 5. què es publicarà -----------------------------------------------------
echo
echo "Canvis a publicar:"
git status --short | sed 's/^/   /'
echo
echo "Missatge: $MISSATGE"
printf 'Publico? [s/N] '
read -r resposta
case "$resposta" in
  s|S|si|SI|Si|y|Y|yes) ;;
  *) groc "Cancel·lat. No s'ha publicat res."; exit 0 ;;
esac

# -- 6. desar el canvi, sincronitzar i pujar ---------------------------------
git add -A
git commit -q -m "$MISSATGE" || { vermell "El commit ha fallat."; exit 1; }

echo "Sincronitzant amb GitHub…"
if ! ERR=$(git pull --rebase --quiet 2>&1); then
  vermell "El teu canvi xoca amb una edició feta a github.com. Git diu:"
  echo "$ERR" | sed 's/^/   /'
  echo
  groc "El teu canvi està desat en un commit, no l'has perdut."
  groc "Per resoldre-ho: edita els fitxers marcats, i després"
  groc "   git add <fitxer> && git rebase --continue && git push"
  groc "O, per deixar-ho com estava i decidir després:"
  groc "   git rebase --abort"
  exit 1
fi

echo "Pujant a GitHub…"
if git push --quiet; then
  echo
  verd "Publicat."
  echo "Cloudflare ho desplega en uns 30 segons: https://xavierrocamaza.org/"
  echo "Si no veus el canvi, recarrega amb Cmd+Shift+R."
else
  vermell "El push ha fallat. Mira l'error de sobre."
  groc "El commit s'ha fet igualment: quan ho arreglis, només cal 'git push'."
  exit 1
fi
