# Donghui Jeong — Academic Homepage

A dependency-free static site for GitHub Pages, migrated from the former Penn State WordPress site.

## Preview locally

```bash
python3 -m http.server 8000
```

Then open `http://localhost:8000`.

## Refresh migrated content

The publication list is maintained in `content/publications.json`, in the same section order and numbering as the CV. Each entry has an explicit year, so the year filter does not mistake journal identifiers or page numbers for years. To rebuild only the publications page after updating this file:

```bash
node scripts/build.mjs --publications-only
```

The CV source and personal BibTeX bibliography are in `CVbib/`; see
[`CVbib/README.md`](CVbib/README.md) for the update procedure and verification notes.
After changing publication data, also refresh the homepage's recent papers and the
research page's paper count:

```bash
python3 scripts/export-publist.py
node scripts/build.mjs --publication-pages
```

The list retains the CV's section order, newest first within each section, with
continuous descending numbering. The homepage's recent-paper cards use the
optional ISO `date` field (publication date, or submission date for preprints);
include it when adding a recent paper. Undated entries fall back to their year.

The snapshot imported from WordPress lives in `content/wordpress-pages.json`. After replacing that file with a newer WordPress REST API export, rebuild the HTML pages with:

```bash
node scripts/build.mjs
```

## Publish with GitHub Pages

1. Create a public GitHub repository.
2. Push this directory to its `main` branch.
3. In the repository, open **Settings → Pages**.
4. Under **Build and deployment**, select **Deploy from a branch**, choose `main` and `/ (root)`, then save.

For a personal site at `https://USERNAME.github.io`, name the repository `USERNAME.github.io`.
