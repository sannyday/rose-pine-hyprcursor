# rose-pine-hyprcursor — love / blue

A personal recolour of [rose-pine-hyprcursor](https://github.com/ndom91/rose-pine-hyprcursor):
the dark BreezeX cursor set repainted in Rosé Pine's *love* pink with a blue
rim.

- **Body:** `#EB6F92` (Rosé Pine *love*)
- **Rim:** `#57B5FF`
- Built at **32 px** — the rims are thin, so larger sizes look smoother

![Cursor showcase](assets/preview.png)

## Installation

> Only usable with Hyprland's [Hyprcursor](https://github.com/hyprwm/hyprcursor)
> format.

### Manual

```sh
git clone https://github.com/sannyday/rose-pine-hyprcursor.git
mkdir -p ~/.local/share/icons/rose-pine-hyprcursor-love-blue
cp -r rose-pine-hyprcursor/manifest.hl rose-pine-hyprcursor/hyprcursors \
  ~/.local/share/icons/rose-pine-hyprcursor-love-blue/
```

Then point Hyprland at it:

```sh
export HYPRCURSOR_THEME="rose-pine-hyprcursor-love-blue"
export HYPRCURSOR_SIZE=32
```

Put those in your session environment (for UWSM: `~/.config/uwsm/env`) and
restart Hyprland. To try it without logging out:

```sh
hyprctl setcursor rose-pine-hyprcursor-love-blue 32
```

Hyprland caches cursors by name: after replacing the files in place, use a new
directory name or restart Hyprland, otherwise `setcursor` keeps serving the old
raster.

### Nix

```nix
{
  inputs.rose-pine-hyprcursor.url = "github:sannyday/rose-pine-hyprcursor";
  # ...
  environment.systemPackages = [
    inputs.rose-pine-hyprcursor.packages.${pkgs.system}.default
  ];
}
```

The package installs to `share/icons/rose-pine-hyprcursor-love-blue`; set
`HYPRCURSOR_THEME` to that name (and `HYPRCURSOR_SIZE=32`) in your session
environment.

## Rebuilding

The editable sources live in `hyprcursors_uncompressed/`: one directory per
cursor, containing the SVG and a `meta.hl` with hotspot, size and overrides.
`hyprcursor-util --create` expects a working state with `manifest.hl` at the
root and the cursor directories under the declared `cursors_directory`
(`hyprcursors`), and the output parent must already exist:

```sh
mkdir -p /tmp/rp/src/hyprcursors /tmp/rp/out
cp -a hyprcursors_uncompressed/. /tmp/rp/src/hyprcursors/
rm -f /tmp/rp/src/hyprcursors/zipup.sh
cp manifest.hl /tmp/rp/src/
hyprcursor-util --create /tmp/rp/src --output /tmp/rp/out
cp -a /tmp/rp/out/theme_rose-pine-hyprcursor-love-blue/hyprcursors/. hyprcursors/
```

Colours come from two hex values in the SVGs (`#191724` body, `#E0DEF4` rim
upstream); this fork swaps them with:

```sh
find hyprcursors_uncompressed -name '*.svg' -print0 | xargs -0 sed -i \
  -e 's/#191724/#EB6F92/gI' -e 's/#E0DEF4/#57B5FF/gI'
```

## Credits

Originally based on [BreezeX_Cursor](https://github.com/ful1e5/BreezeX_Cursor)
by ful1e5 and the [Rose Pine cursor](https://github.com/rose-pine/cursor) work,
packaged for Hyprcursor by [ndom91](https://github.com/ndom91/rose-pine-hyprcursor).
This fork only changes colours and packaging.

## License

GPL-3.0, following the upstream `LICENSE` file.
