# Proton Low Latency Wrapper

This wrapper refreshes the DXVK and VKD3D-Proton low-latency releases from
GitHub, then launches a Proton tool with both low-latency features enabled.
It is intended for Linux Steam installations using a Proton build that
recognizes `PROTON_DXVK_LOWLATENCY` and `PROTON_VKD3D_LOWLATENCY`.

## Install from GitHub

```sh
git clone https://github.com/Syntist/proton-low-latency.git
cd proton-low-latency
./install.sh
```

The installer places `proton_low_latency` in `~/.local/bin`. Add that
directory to `PATH` if needed:

```sh
export PATH="$HOME/.local/bin:$PATH"
```

To uninstall, run `./install.sh --uninstall` from the cloned directory.

## Requirements

Install `curl`, `jq`, `tar`, `zstd`, and `coreutils` (`sha256sum`). The wrapper
needs write access to the Proton tool directory to replace its bundled
payloads. Existing payload directories are moved to a timestamped backup under
`~/.cache/proton-low-latency/backups/` before replacement.

## Install

If you already cloned the repository, run:

```sh
./install.sh
```

This installs the command as `~/.local/bin/proton_low_latency`. If that
directory is not on your `PATH`, add it as shown by the installer. To remove
the installed command, run `./install.sh --uninstall`.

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
