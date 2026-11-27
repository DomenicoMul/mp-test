# website-mp

Sito personale di Michele Petrocelli, realizzato con Jekyll, Docker e predisposto per il deploy su Netlify.

## Architettura Jekyll

Il sito separa il documento HTML globale, le pagine istituzionali e i contenuti editoriali. La gerarchia da rispettare è:

```text
default.html
├── page.html
├── post.html
├── pubblicazione.html
└── blog.html (da predisporre quando verrà sviluppato l'archivio blog)
```

Tutti i layout elencati sono figli diretti di `default.html`.

### Layout

- `_layouts/default.html` è il proprietario del documento HTML5 comune: `<!doctype html>`, tag `<html lang="{{ page.lang | default: site.lang }}">`, include `head.html`, tag `body` e `{{ content }}`.
- `_layouts/page.html` estende `default.html` e contiene header, `main`, sezione contatti e footer. È il layout delle pagine istituzionali.
- `_layouts/post.html` estende direttamente `default.html` ed è il layout del dettaglio post standard.
- `_layouts/pubblicazione.html` estende direttamente `default.html` ed è il layout dedicato al dettaglio delle pubblicazioni.
- `_layouts/blog.html` sarà un layout editoriale autonomo, figlio diretto di `default.html`.

### Include condivisi

- `_includes/head.html`: solo il contenuto di `<head>` — SEO, canonical, Open Graph, Twitter Card, CSS comune e CSS definito con `custom_css`.
- `_includes/header.html`: navigazione principale.
- `_includes/contact.html`: sezione contatti.
- `_includes/footer.html`: footer e caricamento di `assets/js/utility.js`.
- `_includes/post-schema.html`: dati strutturati Schema.org `BlogPosting` comuni a post e pubblicazioni.

### Regole per le pagine

- Le pagine istituzionali usano `layout: page` nel front matter.
- Le pagine mantengono solo il markup specifico del proprio contenuto: non devono includere direttamente `head.html`, `header.html`, `contact.html` o `footer.html`.
- Le pagine non devono contenere `<!doctype html>`, `<html>`, `<head>` o `<body>`: questi elementi sono responsabilità esclusiva di `default.html`.
- Il CSS globale è sempre `assets/css/common.css`; il CSS specifico della pagina si dichiara senza percorso nel front matter, ad esempio `custom_css: style-eventi.css`.
- Il sito è esclusivamente in italiano e i link interni sono senza estensione `.html`.
- `pharmakon.html` è una web app standalone e non usa i layout Jekyll.
- `post-pubblicazioni.html` è un template/statico di riferimento e non è una pagina Jekyll.

### Contenuti editoriali

- I post normali usano `_layouts/post.html` attraverso i default in `_config.yml`.
- I file in `_posts/pubblicazioni/` usano `_layouts/pubblicazione.html` attraverso i default in `_config.yml`.
- I permalink sono definiti come `/blog/:slugified_categories/:slug/` per ottenere URL puliti.
- Le pubblicazioni possono usare nel front matter `editore`, `copertina` e `novita`.


## Utilizzare Docker

al primo avvio:

```docker compose up --build```

per gli avvii successivi:

```
docker compose up
```


Per ripulire cache e container:

```
rm -f .jekyll-metadata
docker compose down
docker compose up
```
