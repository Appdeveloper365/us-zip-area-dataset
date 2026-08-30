# OmniToolkit Support Site

This directory contains the public support and Microsoft Store submission materials for OmniToolkit 1.0.0.

## Site navigation

- [Support Page](index)
- [Privacy Policy](privacy)
- [Terms of Use](terms)
- [Microsoft Store Metadata](microsoft-store-metadata)
- [Support Email Template](support-email-template)

## Files

| File | Purpose | Public site page? |
| --- | --- | --- |
| `index.md` | Customer support, troubleshooting, FAQ, contacts, and policy links | Yes |
| `privacy.md` | Windows desktop privacy disclosures | Yes |
| `terms.md` | Terms governing app use | Yes |
| `microsoft-store-metadata.md` | Partner Center listing and questionnaire source copy | Optional; exclude from navigation if internal |
| `support-email-template.md` | Copyable issue-report template | Optional |
| `_config.yml` | GitHub Pages/Jekyll site title, theme, and header navigation | Configuration |

## Publish with GitHub Pages

1. Review every page, especially third-party service behavior, legal terms, and the Store age-rating answers.
2. Commit and push the `docs` directory to the repository's default branch.
3. In the GitHub repository, open **Settings > Pages**.
4. Under **Build and deployment**, choose **Deploy from a branch**.
5. Select the default branch and the `/docs` folder, then save.
6. Wait for deployment and open the URL shown by GitHub.
7. Replace every `<your-github-pages-domain>` placeholder in `index.md` and `microsoft-store-metadata.md` with the deployed domain/path.
8. Verify the public Support, Privacy Policy, and Terms URLs in a signed-out browser before entering them in Microsoft Partner Center.

Typical project-site URLs use this pattern:

- Support: `https://<github-user>.github.io/<repository>/`
- Privacy: `https://<github-user>.github.io/<repository>/privacy`
- Terms: `https://<github-user>.github.io/<repository>/terms`

## Maintenance

Update the app version, effective dates, feature claims, privacy disclosures, troubleshooting, release notes, age-rating answers, and accessibility notes for every release. Re-audit network endpoints, local storage, permissions, SDKs, and radio behavior before publishing changed policies. Keep policy URLs stable after the Microsoft Store listing goes live.

## Important review note

These materials are structured for a Microsoft Store submission and disclose the current app behavior found in the source. Store rules, IARC questions, laws, and app behavior can change. The publisher remains responsible for accurate Partner Center answers and should obtain legal review appropriate to its jurisdiction and business model.
