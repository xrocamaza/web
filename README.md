# xavierrocamaza.org

Web personal de Xavier Roca-Maza. HTML i CSS purs: no hi ha cap generador, cap
dependència i cap pas de compilació. El que hi ha en aquesta carpeta és
exactament el que es publica.

---

## Com actualitzar-la (el flux recomanat)

La idea és no tornar a pujar fitxers mai més. El repositori de GitHub és
l'original; Cloudflare Pages el publica sol cada vegada que hi deses un canvi.

### Configuració, una sola vegada

1. **Crea el repositori a GitHub.** A <https://github.com/new>, nom `web`,
   públic, i *sense* README ni .gitignore (ja n'hi ha un aquí).

2. **Puja aquesta carpeta.** Des del Terminal, dins d'aquesta carpeta:

   ```sh
   git init -b main
   git add .
   git commit -m "Web nova"
   git remote add origin https://github.com/EL-TEU-USUARI/web.git
   git push -u origin main
   ```

   Si prefereixes no tocar el Terminal: instal·la **GitHub Desktop**, fes
   *File → Add local repository*, tria aquesta carpeta i prem *Publish*.

3. **Connecta Cloudflare Pages al repositori.** Al tauler de Cloudflare:
   *Workers & Pages → Create → Pages → Connect to Git*, tria el repositori i deixa:

   | Camp | Valor |
   | --- | --- |
   | Framework preset | None |
   | Build command | *(buit)* |
   | Build output directory | `/` |

4. **Mou-hi el domini.** A *Custom domains* del projecte nou, afegeix-hi
   `xavierrocamaza.org` i `www.xavierrocamaza.org`, i treu-los del projecte
   antic de pujada manual.

### A partir d'aquí, cada canvi

1. Obre el fitxer a github.com (per exemple `publications.html`).
2. Clica el llapis ✏️ a dalt a la dreta.
3. Edita el text i prem **Commit changes**.
4. Al cap d'uns 30 segons la web està actualitzada.

Res de descarregar, res de tornar a pujar. Si vols treballar en local, edita
els fitxers d'aquesta carpeta i fes `git add . && git commit -m "..." && git push`.

---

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
