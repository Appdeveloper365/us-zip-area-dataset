---
layout: page
title: Privacy Policy
permalink: /privacy
---

[Support](./) | [Privacy Policy](privacy) | [Terms of Use](terms)

# Privacy Policy for OmniToolkit

**Effective date:** August 30, 2026  
**App version:** 1.0.0

This Privacy Policy explains how OmniToolkit, a Windows desktop application, handles information. In this policy, “the developer” means the publisher of OmniToolkit.

## Summary

- OmniToolkit does not require an account.
- The developer does not operate an analytics, advertising, telemetry, or cloud-sync service for the app.
- User-created notes, saved clipboard clips, radio favorites, and app settings are stored locally on the device.
- Online features communicate directly with third-party services that may receive network information such as the user's IP address.
- The developer does not host or relay radio streams.

## Information handled by the app

### Information stored locally

Depending on the features used, OmniToolkit stores the following in app-local preferences or a local SQLite database on the Windows device:

- calendar note titles, descriptions, dates, and reminder times;
- clipboard text and tags that the user saves, including text captured while **Auto-save clips** is enabled;
- radio favorites and station details;
- display and feature preferences; and
- bundled or refreshed utility datasets used for ZIP, area-code, holiday, and station lookup.

This information is used to provide the requested features. It is not uploaded to an OmniToolkit account or developer-operated server. Anyone with access to the Windows account or device may be able to access locally stored information. Users should not save sensitive clipboard content and should secure their Windows account.

### Information sent to third parties

When an online feature is used, the app makes direct HTTPS requests to the relevant provider:

- **Open-Meteo:** A city search term is sent to its geocoding service. Coordinates, timezone, and forecast parameters for the selected city are sent to its forecast service.
- **Radio Browser:** Station search terms or selected categories are sent to retrieve public station-directory results.
- **Radio station operators and their delivery providers:** Selecting a station causes the media component to connect directly to the station's public stream URL. Those operators provide the audio and may receive standard connection data.
- **GitHub and OpenDataSoft:** The app may request public ZIP or area-code datasets to refresh bundled lookup information.

These providers may automatically receive the IP address, request time, user-agent or device/network metadata, and other standard web-request information. Their handling of information is governed by their own privacy policies and practices. The developer does not control those third parties.

## Information the developer does not collect

The current version does not include developer-operated collection of names, email addresses, phone numbers, precise device location, advertising identifiers, payment details, contacts, photos, microphone recordings, or camera data. It does not include developer-operated behavioral analytics, advertising, telemetry, or cloud backup. Information voluntarily included in a support email is received and used to answer that request.

## Clipboard access

If **Auto-save clips** is enabled, OmniToolkit checks the text clipboard while the relevant app feature is running and stores newly observed text locally. Clipboard text is not sent to the developer. Users can disable Auto-save clips in app settings and delete saved clips. Passwords, authentication codes, financial details, health information, and other secrets should not be copied while monitoring is enabled.

## Data retention and deletion

Local information remains on the device until it is deleted in the app, removed through Windows app reset, removed during uninstall or profile cleanup, or otherwise deleted from storage. The developer cannot remotely retrieve or delete local data. Support correspondence is retained only as reasonably necessary to respond, maintain support records, prevent abuse, or meet legal obligations. Users may request deletion of support correspondence by contacting the support email, subject to applicable recordkeeping requirements.

## Security

Online requests implemented by the app use HTTPS. No method of storage or internet transmission is completely secure. Users are responsible for maintaining device security, installing Windows updates, restricting access to their Windows profile, and avoiding sensitive content in notes or saved clips.

## Children

OmniToolkit is a general-audience utility and is not directed to children under 13. The developer does not knowingly collect children's personal information through an OmniToolkit account or backend because no such account or backend exists. Third-party radio programming can vary and may not be suitable for every age.

## International use

Third-party services and stream operators may process network requests in countries other than the user's own. Their policies govern those transfers and processing.

## Changes to this policy

This policy may be updated when app behavior, third-party services, or legal requirements change. The “Effective date” will be revised when a new policy is published. Material changes should be made available through this support site or the app's Microsoft Store listing.

## Radio streams and content ownership

OmniToolkit does not host, proxy, cache, relay, or operate the radio streams listed in the app. The developer does not claim ownership of station names, brands, broadcasts, music, speech, advertising, or other streamed content. Requests travel from the user's device to the relevant directory service or stream provider. Stream operators are responsible for their content, availability, licensing, privacy practices, and legal compliance.

## Radio Streaming Disclaimer

This application does not host, store, relay, rebroadcast, or redistribute any audio content. All radio streams are provided directly by their respective owners, and the app only passes the publicly available stream URL to the user’s media player. The app functions solely as a directory and playback tool. The developer does not operate or maintain any streaming servers and has no ownership or control over the content, availability, or licensing of any stream. If a station becomes unavailable, changes its stream URL, or requests removal, the app will comply, but the developer is not responsible for outages or content decisions made by the stream owners. Only the application itself is commercialized; the radio content remains the property of its respective owners.

## Contact

For privacy questions or requests, email [gmailbox365@gmail.com](mailto:gmailbox365@gmail.com?subject=OmniToolkit%20Privacy%20Request) with the subject **OmniToolkit Privacy Request**. Do not include unnecessary sensitive information.

[Return to Support](./) | [Read the Terms of Use](terms)
