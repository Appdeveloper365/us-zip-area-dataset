# Microsoft Store Metadata Package — OmniToolkit

Everything below maps directly to fields in **Microsoft Partner Center → Store listing / Properties / Age ratings**. Character limits are noted where Partner Center enforces them.

---

## Identity

| Field | Value |
|-------|-------|
| App name | OmniToolkit |
| Version | 1.0.0 |
| Publisher display name | Appdeveloper365 |
| Category | Music (subcategory: Radio) |
| Support contact / email | gmailbox365@gmail.com |
| Website / support page URL | `https://appdeveloper365.github.io/<repository-name>/` |
| Privacy policy URL (required) | `https://appdeveloper365.github.io/<repository-name>/privacy` |

<!-- Optional contact details for the Partner Center "Support contact info" section only.
Do not place these anywhere else. Uncomment and fill in if desired:
Support phone: +1 (___) ___-____
Business address: Street, City, State ZIP, Country
-->

---

## Short Description (≤ 200 characters)

> Discover and play internet radio stations from around the world. A fast, clean directory and playback tool for Windows — no account, no ads from us, no data collection.

*(191 characters)*

## Long Description (Partner Center "Description", ≤ 10,000 characters)

> **OmniToolkit** is a fast, lightweight internet radio directory and player for Windows. Browse thousands of publicly available stations by genre, country, and language, hit play, and enjoy — no account, no sign-up, and no personal data collection.
>
> Built as a native Windows desktop app, OmniToolkit starts instantly, stays out of your way, and remembers your favorites locally on your own device. Whether you want news from home, jazz from Paris, or talk radio from across the globe, your next station is two clicks away.
>
> **HIGHLIGHTS**
>
> • Browse a large directory of publicly available internet radio stations
> • Search and filter by genre, country, and language
> • One-click playback with instant station switching
> • Favorites and recently played lists — stored only on your device
> • Sleek, keyboard-friendly interface with light and dark themes
> • No account required, no developer ads, no tracking, no data collection
> • Lightweight and battery-friendly
>
> **YOUR PRIVACY**
>
> OmniToolkit collects no personal data. Favorites and settings never leave your device. See our privacy policy for full details.
>
> **IMPORTANT — RADIO STREAMING DISCLAIMER**
>
> This application does not host, store, relay, rebroadcast, or redistribute any audio content. All radio streams are provided directly by their respective owners, and the app only passes the publicly available stream URL to the user’s media player. The app functions solely as a directory and playback tool. The developer does not operate or maintain any streaming servers and has no ownership or control over the content, availability, or licensing of any stream. If a station becomes unavailable, changes its stream URL, or requests removal, the app will comply, but the developer is not responsible for outages or content decisions made by the stream owners. Only the application itself is commercialized; the radio content remains the property of its respective owners.
>
> Station owners may request listing corrections or removal at any time via gmailbox365@gmail.com.
>
> Playback requires an internet connection. Individual streams may include advertising inserted by the station owners.

## Features List (Partner Center "App features", up to 20 entries, ≤ 200 chars each)

1. Directory of thousands of publicly available internet radio stations
2. Search and filter by genre, country, and language
3. One-click playback with instant station switching
4. Local favorites and recently played lists
5. Light and dark themes
6. Full keyboard navigation and screen reader support
7. No account, no tracking, no data collection
8. Lightweight native Windows app

## Keywords (Partner Center "Search terms", max 7 terms)

1. internet radio
2. radio player
3. online radio
4. live radio
5. radio stations
6. world radio
7. music streaming

## Screenshot Captions (≤ 200 characters each)

1. "Browse thousands of stations by genre, country, and language."
2. "One-click playback — switch stations instantly."
3. "Keep your favorite stations one click away, stored only on your device."
4. "Powerful search finds the right station in seconds."
5. "Light and dark themes that follow your Windows preference."
6. "Now playing view with clean, distraction-free controls."

## Release Notes (version 1.0.0)

> **Version 1.0.0 — initial release**
> • Station directory with search and filters by genre, country, and language
> • One-click playback with favorites and recently played (stored locally)
> • Light and dark themes
> • Keyboard navigation and screen reader support
> • No account required; no personal data collected

---

## Age Rating Questionnaire (IARC, Partner Center "Age ratings")

Answer the IARC questionnaire as follows. Expected outcome: **IARC 3+ / ESRB Everyone / PEGI 3** with an "Users Interact / Unrestricted Internet" style interactive element note where applicable.

| Question | Answer |
|----------|--------|
| Does the app contain violence, blood, or gore? | **No** |
| Does the app contain sexual or suggestive content or nudity? | **No** |
| Does the app contain profanity or crude humor? | **No** |
| Does the app reference or depict alcohol, tobacco, or drugs? | **No** |
| Does the app contain gambling (simulated or real)? | **No** |
| Does the app contain horror or fear themes? | **No** |
| Does the app allow users to communicate or interact with each other? | **No** (no chat, comments, or social features) |
| Does the app share user-provided content with other users? | **No** |
| Does the app share the user's location with other users? | **No** |
| Does the app collect or share personal information? | **No** |
| Does the app contain in-app purchases or offer digital goods? | **No** (adjust if you add IAP later) |
| Does the app contain advertising? | **No developer advertising.** Note: third-party radio streams may carry audio ads inserted by station owners; the app itself displays none. |
| Does the app provide unrestricted access to the internet (e.g., open browser)? | **No** — it accesses only curated, publicly available radio stream URLs. |
| Does the app stream or provide access to content not rated by IARC (e.g., live audio)? | **Yes** — live internet radio provided by third-party station owners. Declare this where the questionnaire asks about access to real-time or unrated third-party content. |

**Note for the "unrated content" disclosure:** live radio content is produced and controlled entirely by third-party station owners; content varies by station and cannot be pre-rated.

---

## Accessibility Notes (for the "This app has been tested to meet accessibility guidelines" declaration)

Only check Partner Center's accessibility box after verifying the app against these criteria; the notes below describe the intended, testable behavior of version 1.0.0:

- **Keyboard:** all functionality (browse, search, play/stop, volume, favorites) is operable by keyboard alone; visible focus indicators throughout; no keyboard traps.
- **Screen readers:** UI controls expose names, roles, and states via UI Automation; tested with Windows Narrator; playback state changes are announced.
- **Contrast and theming:** text meets WCAG 2.1 AA contrast (4.5:1); the app respects Windows high-contrast themes and light/dark preference.
- **Scaling:** layout reflows correctly at 100–200% display scaling and with enlarged system text sizes.
- **Audio:** no audio plays automatically at launch; volume is user-controlled and remembered; playback never blocks system audio controls.
- **No time limits:** no timed interactions anywhere in the UI.

---

## Properties (Partner Center "Properties" page)

| Field | Value |
|-------|-------|
| Category | Music |
| Subcategory | Radio |
| Privacy policy URL | `https://appdeveloper365.github.io/<repository-name>/privacy` |
| Website | `https://appdeveloper365.github.io/<repository-name>/` |
| Support contact info | gmailbox365@gmail.com (+ optional phone/address from the comment block above) |
| System requirements — internet | Required for playback |
