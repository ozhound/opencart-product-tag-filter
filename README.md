# OpenCart Product Tag Filter

OCMOD extension that adds tag filtering to the admin product list page for OpenCart 3.x.

**GitHub**: https://github.com/ozhound/opencart-product-tag-filter

## Installation

1. Upload `upload/system/product_tag_filter.ocmod.xml` via Extensions → Installer
2. Go to Extensions → Modifications and click Refresh
3. Clear cache (Dashboard → Gear Icon → Refresh both)

## Usage

Navigate to Catalog → Products and use the new "Tag" filter field.

## Compatibility

- OpenCart 3.0.x
- Tested on 3.0.4.1

## What it does

Adds a tag filter field to the admin product list that:
- Searches product tags
- Supports partial matching
- Maintains filter state across pagination
- Uses OCMOD (no core file modifications)

---

## Downloads Folder Organizer

A standalone shell script (`organize-downloads.sh`) is included to sort files in a Downloads folder into subdirectories by type.

### Usage

```bash
# Organize ~/Downloads (default)
./organize-downloads.sh

# Organize a specific directory
./organize-downloads.sh /path/to/folder
```

### Categories

| Folder | File types |
|---|---|
| Images | jpg, png, gif, svg, webp, psd, ... |
| Videos | mp4, mkv, avi, mov, webm, ... |
| Music | mp3, wav, flac, aac, ogg, ... |
| Documents | pdf, doc/x, xls/x, ppt/x, txt, csv, epub, ... |
| Archives | zip, tar, gz, 7z, rar, ... |
| Installers | exe, msi, dmg, deb, rpm, ... |
| DiskImages | iso, img, vmdk, ... |
| Code | py, js, ts, sh, go, rs, html, css, json, ... |
| Fonts | ttf, otf, woff, woff2, ... |
| Torrents | torrent, metalink |
| Other | Everything else |
