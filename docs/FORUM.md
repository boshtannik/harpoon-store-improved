# Forum topic post — Harpoon Store Improved

Ready-to-paste text for the Sailfish OS forum release topic. Rebranded to
“Harpoon Store Improved” and reduced to one set of names.

---

## [RELEASE] Harpoon Store Improved

**TL;DR:** Harpoon Store Improved lets you browse the Harpoon Store and install apps with Harpoon. Harpoon installs; the Store lists; this app helps you find.

### Who is who

Four names get mixed up. They are four separate things:

| Name | What it is |
| --- | --- |
| **Harpoon** | The installer app, by Juhani Lehtimaeki. It does the actual installing. |
| **Harpoon Store** — `harpoon-store.manisak.com` | A website, by manisak. It lists community apps: descriptions, screenshots, download links. |
| **Harpoon Store app** | Another client for that same website, by manisak. It is rarely maintained. |
| **Harpoon Store Improved** — this app | A new client for the same website. It helps you find an app and hands the install to Harpoon. |

So:

→ `harpoon-store.manisak.com` holds the data
→ **Harpoon Store Improved** (or manisak’s app, Harpoon Store) shows the catalogue
→ **Harpoon** installs.

The install button only opens Harpoon with the repository pre-filled. Nothing is installed silently.

### Why another client?

manisak’s app is rarely maintained, and browsing the website in a phone browser is awkward. Harpoon Store Improved is a parallel client: same catalogue, built phone-first and actively developed.

### Features

- Browse, search and filter community apps
- App details, screenshots, releases and comments
- “Install via Harpoon” in the pull-down menu
- English, Russian, French, Italian, German, Ukrainian, Finnish
- No accounts, no telemetry, no offline cache

### Requirements

- Harpoon must be installed
- aarch64 devices only for now for this app

### Downloads

- [Harpoon Store Improved — latest release](https://github.com/boshtannik/harpoon-store-improved/releases/latest) — five new languages
- [Harpoon](https://github.com/JuhaniLehtimaeki/Harpoon/releases/latest)

Publish to harpoon-store:

1. To publish a new app: Home → About → Publish new app.
2. Or log in at [Harpoon Store](https://harpoon-store.manisak.com/).

How to install an app:

1. Through `harpoon-store.manisak.com` → Harpoon
2. Through the **Harpoon Store Improved** client → Harpoon
3. Through the old `harpoon-store` app → Harpoon

Contributions are welcome: open or pick an Issue, make the change, send a pull request (one feature per commit). You can do the whole thing from your phone with `sailfish-opencode` — no PC needed.
