# Andres Villa Torres — CV

Static, single-page curriculum vitae: semantic HTML, JSON-LD `Person` metadata for search and assistants, print-optimized CSS (A4), and layout tuned for small screens before export.

## Files

- `index.html` — full CV, styles, and client-side “Save as PDF” via the system print dialog.

## Local preview

Any static file server works, for example:

```bash
python3 -m http.server 8080
```

Open `http://localhost:8080`.

## Save as PDF

Use **Download PDF** in the top bar. In the print dialog, choose **Save as PDF** (Chrome, Edge, Safari, Firefox). On mobile, the same button opens the system print flow; use **Save as PDF** or your browser’s share/export option if print is not available.

## Deploy to Wooven

This project is a folder of static files suitable for [wooven-publish](https://github.com/woovendev/wooven-publish).

Install (adds `wooven-publish` under `~/.wooven/bin`):

```bash
curl -fsSL https://wooven.dev/skill/install.sh | bash
```

Ensure `~/.wooven/bin` is on your `PATH`, then from this repository root:

```bash
chmod +x scripts/publish-to-wooven.sh
./scripts/publish-to-wooven.sh --client cursor
```

This copies `index.html` into `web/` (ignored by git) and publishes that folder. Publishing the repository root can fail if the Wooven API rejects certain filenames such as `LICENSE`.

The CLI prints a live `https://*.wooven.dev/` URL. Anonymous publishes expire in about 24 hours unless you claim or extend per Wooven docs.

## License

See [LICENSE](./LICENSE) (MIT).
