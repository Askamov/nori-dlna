# nori-dlna

A plugin for [nori](https://github.com/norifm/nori) that plays your music on a UPnP/DLNA renderer on your
network: a network receiver, a speaker or a TV. The device fetches the audio from nori over Wi-Fi or
Ethernet, with no AirPlay and no Bluetooth. What the plugin does for a listener is in
[ABOUT.md](ABOUT.md), the page nori shows.

Made by [Askamov](https://github.com/Askamov). Tested with nori 1.3.0 on macOS and a Yamaha R-N602.

## Install

In nori, open **Settings › Plugins › Get plugins › Repos**, choose **Add repo** and enter:

```
Askamov/nori-dlna
```

Then install **DLNA** from the **Devices** page of **Get plugins**. nori offers its updates from then on.

To install without the repo, download `dist/nori-dlna-<version>.noriplugin` and give nori its path with
**Install from file** on the **Get plugins** page.

On macOS, allow nori in **System Settings › Privacy & Security › Local Network**. Without it nori finds
no renderer.

## Build

The toolchain is pinned in `rust-toolchain.toml`. To build the plugin and pack it, run:

```sh
./pack.sh
```

The package is `dist/nori-dlna-<version>.noriplugin`. To run the tests of the UPnP formats, run
`cargo test`.

## Release

1. Set the new `version` in `Cargo.toml` and run `./pack.sh`.
2. Sign the package with the key this repo's versions are signed with. From a checkout of nori, run:

   ```sh
   cargo run -p nori-plugin-sdk --example sign -- KEYFILE dist/nori-dlna-<version>.noriplugin
   ```

3. Add the version to `index.json` with the `sha256`, `key` and `signature` the command printed, and
   commit it with the package.

nori installs an update only when the key that signed the installed version signed it too.

## License

AGPL-3.0-or-later, as nori's plugin SDK. See [LICENSE](LICENSE).
