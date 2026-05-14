# Andres Villa Torres — CV

Static CV site in two shapes:

| Version | Path | Use case |
|--------|------|----------|
| **Full** | [`index.html`](./index.html) at repo root | Complete history, awards grid, long-form sections |
| **Compact (≈2 pages A4)** | [`compact/index.html`](./compact/index.html) | Recruiter skim, events, “send a PDF” defaults |

Both are plain HTML + CSS + a small print helper (system **Save as PDF**).

## Local preview

```bash
python3 -m http.server 8080
```

Open `http://localhost:8080` for the full CV, or `http://localhost:8080/compact/` for the compact build.

## Save as PDF

Use **Download PDF**, then **Save as PDF** in the print dialog. Compact layout uses smaller type and margins in `@media print`; if a third page appears, try **minimum margins** in the print dialog.

## Deploy to Wooven

Install [wooven-publish](https://github.com/woovendev/wooven-publish):

```bash
curl -fsSL https://wooven.dev/skill/install.sh | bash
```

Put `~/.wooven/bin` on your `PATH`, then:

**Full site** (copies root `index.html` into `web/` — gitignored):

```bash
chmod +x scripts/publish-to-wooven.sh scripts/publish-compact-to-wooven.sh
./scripts/publish-to-wooven.sh --client cursor
```

**Compact site** (separate Wooven URL):

```bash
./scripts/publish-compact-to-wooven.sh --client cursor
```

Publishing the repository root can fail if the Wooven API rejects certain root files (for example `LICENSE`); the scripts publish only the generated folders.

## License

[MIT](./LICENSE)
