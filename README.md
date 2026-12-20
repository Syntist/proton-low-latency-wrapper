# Proton Low Latency Wrapper

This wrapper refreshes the DXVK and VKD3D-Proton low-latency releases from
GitHub, then launches a Proton tool with both low-latency features enabled.
It is intended for Linux Steam installations using a Proton build that
recognizes `PROTON_DXVK_LOWLATENCY` and `PROTON_VKD3D_LOWLATENCY`.

## Install directly from the public URL

```sh
curl -fsSL https://raw.githubusercontent.com/Syntist/proton-low-latency-wrapper/main/install.sh | bash
```

This downloads the installer and wrapper directly from the public GitHub
repository, so you do not need to clone or fetch the repository first. It
places `proton_low_latency` in `~/.local/bin`. Add that directory to `PATH`
if needed:

```sh
export PATH="$HOME/.local/bin:$PATH"
```

To uninstall, run the same public installer with `--uninstall`:

```sh
curl -fsSL https://raw.githubusercontent.com/Syntist/proton-low-latency-wrapper/main/install.sh | bash -s -- --uninstall
```

Set `PROTON_LOW_LATENCY_REPO` and `PROTON_LOW_LATENCY_BRANCH` to install from
a different public GitHub repository or branch.

## Contributing

Contributions are welcome. Open an issue for bugs or proposed changes, or
submit a pull request with a clear description of the change and how you
verified it. Keep installer changes safe to rerun, preserve existing Proton
payloads before replacing them, and never commit credentials or personal
tokens.

## Acknowledgements

This wrapper installs and launches the low-latency components published by
[netborg-afps/dxvk-low-latency](https://github.com/netborg-afps/dxvk-low-latency)
and
[netborg-afps/vkd3d-low-latency](https://github.com/netborg-afps/vkd3d-low-latency).
Those projects retain their own licenses and attribution. See the upstream
repositories for their source, documentation, and license terms.

## Requirements

Install `curl`, `jq`, `tar`, `zstd`, and `coreutils` (`sha256sum`). The wrapper
needs write access to the Proton tool directory to replace its bundled
payloads. Existing payload directories are moved to a timestamped backup under
`~/.cache/proton-low-latency/backups/` before replacement.

## Steam launch options

Set the game's compatibility tool to the desired Proton-CachyOS version. In
the game's Steam launch options, use:

```text
LOW_LATENCY=nightly proton_low_latency %command%
```

The wrapper determines the Proton directory from Steam's command and passes
the remaining arguments through. By default it uses the latest stable release.
It checks the release asset digests and downloads only when a component has
changed. `LOW_LATENCY=nightly` selects the newest GitHub prerelease that has a
matching binary asset; `LOW_LATENCY=0` disables both replacement and Proton's
low-latency switches. Use `--no-update` to skip update checks for one launch.

## Manual update

```text
proton-low-latency update /path/to/steamapps/common/Proton-CachyOS
```

To update one component only, use `--dxvk-only` or `--vkd3d-only` before the
Proton script when launching. Release assets are selected for the host
architecture and their GitHub-published SHA-256 digest is checked before
installation. Set `LOW_LATENCY=nightly` in Steam's launch options to use the
newest upstream prerelease instead of stable.

The nightly channel follows prereleases published on the upstream GitHub
repositories. It does not download temporary GitHub Actions artifacts, which
expire and generally require an authenticated API request.
