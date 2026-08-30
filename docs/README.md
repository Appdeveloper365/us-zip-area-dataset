# OmniToolkit — Support Site

GitHub Pages-ready support site for **OmniToolkit** (Windows desktop app, Microsoft Store).

## Pages

| Page | File | Purpose |
|------|------|---------|
| Support | [index.md](index.md) | Support page — contact info, troubleshooting, FAQ, disclaimer |
| Privacy Policy | [privacy.md](privacy.md) | Required by the Microsoft Store for any app that accesses the internet |
| Terms of Use | [terms.md](terms.md) | User responsibilities, liability limits, streaming disclaimer |

## Publishing with GitHub Pages

1. Push this `docs/` folder to your repository's default branch.
2. In the repository: **Settings → Pages → Source → Deploy from a branch**, select your branch and the `/docs` folder, then save.
3. Your site will be published at `https://appdeveloper365.github.io/<repository-name>/`.

Once live, use these URLs in Microsoft Partner Center:

- **Support contact info / website:** `https://appdeveloper365.github.io/<repository-name>/`
- **Privacy policy URL** (required): `https://appdeveloper365.github.io/<repository-name>/privacy`
- **Terms URL:** `https://appdeveloper365.github.io/<repository-name>/terms`

## Optional contact details

The support phone number and business address slots are present as HTML comments at the top of `index.md`. Uncomment and fill them in only if you want them published — per policy they should appear only on the Support page and in the Store metadata, nowhere else.

## Related files (not part of the published site)

- `../store/microsoft-store-metadata.md` — full Partner Center metadata package
- `../store/support-email-template.md` — email template for users reporting issues
