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
3. Your site will be published at `https://appdeveloper365.github.io/OmniToolkit/`.

Once live, use these URLs in Microsoft Partner Center:

- **Support contact info / website:** `https://appdeveloper365.github.io/OmniToolkit/`
- **Privacy policy URL** (required): `https://appdeveloper365.github.io/OmniToolkit/privacy`
- **Terms URL:** `https://appdeveloper365.github.io/OmniToolkit/terms`

## Optional contact details

The support phone number and business address slots are present as HTML comments at the top of `index.md`. Uncomment and fill them in only if you want them published — per policy they should appear only on the Support page and in the Store metadata, nowhere else.

## Related files (not part of the published site)

- `../store/microsoft-store-metadata.md` — full Partner Center metadata package
- `../store/support-email-template.md` — email template for users reporting issues

## Data Source Disclaimer

OmniToolkit uses a combination of local processing and publicly available third‑party data sources. Each module retrieves or processes information differently, and the application does not host or control external data. The following statements describe how each module obtains its data and what limitations apply:

### WEATHER MODULE

Weather data is retrieved from publicly available third‑party weather APIs. OmniToolkit does not host, store, or generate weather information. All weather conditions and forecasts originate from external providers, and availability or accuracy depends on those services. Outages or changes in weather data are caused by the data provider, not the OmniToolkit application.

### CALENDAR MODULE

Holiday and calendar observance data comes from publicly available datasets. OmniToolkit does not define or modify holiday rules, dates, or classifications. All holiday information originates from external authorities, and changes in observances or definitions are determined by those authorities, not the OmniToolkit application.

### RADIO MODULE

This application does not host, store, relay, rebroadcast, or redistribute any audio content. All radio streams are provided directly by their respective owners, and the app only passes the publicly available stream URL to the user’s media player. OmniToolkit functions solely as a directory and playback tool. The developer does not operate or maintain any streaming servers and has no ownership or control over the content, availability, or licensing of any stream. If a station becomes unavailable, changes its stream URL, or requests removal, the app will comply, but the developer is not responsible for outages or content decisions made by the stream owners. Only the application itself is commercialized; the radio content remains the property of its respective owners.

### CALCULATOR MODULE

The Calculator module performs all calculations locally on the user’s device. It does not connect to external servers, APIs, or third‑party data providers. All results are computed directly within the application, and no external data is transmitted or retrieved during calculator operations.

### ZIP + AREA CODE LOOKUP MODULE

ZIP and area code lookup data is sourced from curated public datasets derived from postal and telecommunications records. OmniToolkit does not generate ZIP codes, area codes, city mappings, or regional assignments. All lookup results originate from third‑party datasets, and changes in postal or telecom assignments are determined by the respective authorities, not the OmniToolkit application. Missing or outdated entries reflect changes in external datasets rather than an error in the app.
