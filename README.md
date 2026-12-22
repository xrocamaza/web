# xavierrocamaza.org

Web personal de Xavier Roca-Maza. HTML i CSS purs: no hi ha cap generador, cap
dependència i cap pas de compilació. El que hi ha en aquesta carpeta és
exactament el que es publica.

---

## Com actualitzar-la

La configuració ja està feta: el repositori `xrocamaza/web` a GitHub és
l'original, i Cloudflare el publica sol cada vegada que hi arriba un canvi.
No cal tornar a pujar fitxers mai més.

### Opció 1 — un canvi petit de text, des de qualsevol lloc

1. Obre el fitxer a <https://github.com/xrocamaza/web> (per exemple `talks.html`).
2. Clica el llapis ✏️ a dalt a la dreta.
3. Edita i prem **Commit changes**.

Al cap d'uns 30 segons ja és a xavierrocamaza.org. No cal ni tenir el Mac a mà.

### Opció 2 — des del Mac, amb fitxers nous

Edita el que vulguis en aquesta carpeta (HTML, PDF nous a `doc/`…) i després:

```sh
cd ~/physics/web_infn_20261221/web-nova
./publica.sh "afegida la xerrada de Sevilla"
```

El missatge és opcional; sense ell en posa un amb la data. L'script:

- es baixa el que hagis editat a github.com, per no trepitjar-ho;
- comprova que cap fitxer passi de 25 MiB, que és el límit de Cloudflare;
- comprova que cap enllaç apunti a un PDF que no existeix (l'errada típica
  quan copies un bloc i canvies el nom del fitxer);
- et mostra què canviarà i t'ho fa confirmar abans de publicar.

Si una de les comprovacions et para i saps què fas, `./publica.sh --force "..."`.

Si has editat **el mateix fitxer** aquí i a github.com, l'script s'atura i
t'explica com resoldre-ho. El teu canvi queda desat en un commit; no es perd.

### Si prefereixes fer-ho a mà

```sh
git add -A && git commit -m "el que sigui" && git pull --rebase && git push
```

## Afegir coses

Totes les pàgines llargues funcionen igual: una llista `<ol class="entries">`
amb un bloc `<li>` per entrada. **Per afegir-ne una, copia un bloc `<li>`
sencer, enganxa'l a dalt de tot de la llista i canvia'n el text.** Els fitxers
duen comentaris HTML que t'ho recorden al lloc exacte.

| Vull afegir… | Fitxer |
| --- | --- |
| Un article | `publications.html` |
| Una xerrada o seminari | `talks.html` |
| Una tesi dirigida | `students.html` |
| Un proceeding | `proceedings.html` |
| Un capítol de llibre | `books.html` |
| Un congrés organitzat | `orgconf.html` |
| Una assignatura | `teaching.html` |
| Un premi | `awards.html` |

Els PDF nous van a `doc/seminars/` (xerrades) o `doc/thesis/` (tesis), amb el
mateix criteri de noms que els que ja hi ha: `2026-dec-11-sevilla.pdf`,
`thesis-nom-cognom.pdf`.

**Important:** Cloudflare Pages no accepta cap fitxer de més de 25 MiB. Si un
PDF de transparències passa d'aquesta mida, comprimeix-lo abans de pujar-lo
(a macOS: Vista Prèvia → Exporta → Filtre Quartz → *Reduce File Size*, o bé
`gs -sDEVICE=pdfwrite -dPDFSETTINGS=/ebook`).

---

## Què hi ha a cada lloc

```
index.html              portada
bio.html                recerca (el text llarg)
publications.html       articles
books.html              capítols de llibre
proceedings.html        proceedings
talks.html              xerrades i seminaris
orgconf.html            congressos organitzats
teaching.html           docència
students.html           tesis dirigides
experience.html         càrrecs, habilitacions, revisions
awards.html             premis i beques
em-problems-2014-2015.html   arxiu de problemes d'Elettromagnetismo
code/code.html          codi HFBCS+QRPA
publica.sh              publica els canvis (vegeu més amunt)

assets/style.css        tot l'estil del web (un sol fitxer)
assets/site.js          el cercador de les llistes i el botó clar/fosc
assets/img/portrait.jpg el retrat de la portada  ← canvia'l quan vulguis
assets/favicon.svg      la icona de la pestanya

doc/                    PDF: transparències, tesis, CV, habilitacions
pictures/               fotografies antigues
nsaa_2017/              web de la conferència NSAA 2017
```

### Canviar el retrat

Substitueix `assets/img/portrait.jpg` per una foto teva actual. Qualsevol mida
val; la proporció que queda millor és vertical, 4:5 (per exemple 920 × 1150 px).
No cal tocar cap HTML.

### Canviar els colors

Tot són variables al començament d'`assets/style.css`. El color principal és
`--accent`; canvia'n el valor i canvia a tot el web.

---

## Pendent de revisar

Hi ha tres punts que no he pogut confirmar i que convé que miris:

- `teaching.html` — la secció de la UB diu **«Course name»**: posa-hi les teves
  assignatures.
- `experience.html` — els anys **2020** (promoció a Associate Professor a Milà)
  i **2026** (inici a la UB) són una estimació.
- `doc/cv/cv-eng.pdf` — el CV que hi ha enllaçat és del 2014 i encara diu
  «Assistant Professor, University of Milan».
