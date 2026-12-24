<p align="center">
  <img src="icons/172x172/harbour-harpoonstore-improved.png" width="128" alt="Harpoon Store Improved icon">
</p>

<h1 align="center">Harpoon Store Improved for Sailfish OS</h1>

<p align="center"><strong>A phone-first client for the Harpoon Store catalog.</strong></p>

**Harpoon Store Improved** lets you browse apps published on the [Harpoon Store](https://harpoon-store.manisak.com/), read about each app, and open it in **Harpoon** to install. Everything happens in a native Sailfish OS app.

It is a client, not the store: the catalog lives at `harpoon-store.manisak.com`, and **Harpoon** does the actual installing.

## What you can do

- **Browse what's new and popular.** See fresh releases, popular apps and featured picks on the home page.
- **Explore by category.** Jump from a category to all apps in it, or search across several categories at once.
- **Search everything.** Find apps by name, developer, category or words from the description.
- **See the full picture.** Open an app card for its description, screenshots, rating, comments, and links to releases, the source repository and its Harpoon Store page.
- **Swipe through something random.** Use Random explore to flip through a shuffled stack of the whole catalog.
- **Install with Harpoon.** The install button opens Harpoon with the repository already filled in. Nothing is installed silently.
- **Share apps.** Send a link to an app to a friend.
- **Use it in your language.** English, Russian, French, Italian, German, Ukrainian and Finnish are supported; the interface follows the system language.

## Why it's convenient

- Native Sailfish OS look and feel — no browser, no telemetry. An account is only needed to comment or rate apps.
- The catalog stays out of the way: it loads over the network and is not stored offline.
- Everything is in one place: browse, search, read, share and install.

## Compatibility

Built for **aarch64** devices running **Sailfish OS 5.x**.

## Installation

1. Download the latest `harbour-harpoonstore-improved-<version>.aarch64.rpm` from
   [Releases](https://github.com/boshtannik/harpoon-store-improved/releases).
2. Install it on the phone — for example, open the file in a file manager, or run:

   ```sh
   devel-su pkcon install-local harbour-harpoonstore-improved-*.aarch64.rpm
   ```

3. To install apps from the catalog, install **Harpoon** as well. Harpoon Store Improved
   only opens Harpoon; it does not install packages by itself.

The catalog is the public [Harpoon Store](https://harpoon-store.manisak.com/).

## Links

- [Harpoon Store](https://harpoon-store.manisak.com/app/165)
- [Releases](https://github.com/boshtannik/harpoon-store-improved/releases)
- [Report an issue](https://github.com/boshtannik/harpoon-store-improved/issues)

Technical notes and build scripts live in the repository; this README is for
people who just want to use the app.

## Special thanks

- **Lehtimaeki** — for creating Harpoon, which this whole app is built around.
- **Laurent_C** — for providing the app icons used in this release.
- **guillermoto** — for the fix that avoids a libhybris bug.
- **manuel.sailfish** — for building the Harpoon Store registry and supporting it.
- **Mister_Magister** — for being fine with just OpenRepos.
- **Ahtisilli, Ropelius, manuel.sailfish, Unhallowed, chazaq, unmaintained, msobol, projectmoon, myjolla_ph** — for testing until the Jolla Phone 2026 binary was finally started.
- And to the **Sailfish community** — for posting new apps into the store registry regularly, using this app, and keeping it alive (almost 100 installs per version).

## License

MIT. See [LICENSE](LICENSE).

> Independent client for the public Harpoon Store. Not affiliated with
> Jolla Ltd., the Harpoon Store, or the Harpoon installer.
