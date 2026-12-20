# Proton Low Latency Wrapper

A standalone updater for the low latency DXVK and VKD3D-Proton DLLs used
by x86-64 Proton-CachyOS and Proton-Wineland. It updates only the alternate
DLL directories supported by the selected Proton. Your installed Wineland
build may support only DXVK low latency.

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

From a local checkout, run `./install.sh` to install the wrapper from that
checkout.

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

## Update step by step

1. Install `curl`, `jq`, `tar`, `zstd`, `unzip`, `coreutils`, and
   `util-linux` (`flock`). Close games using the Proton you plan to update.
2. Run `proton_low_latency` in a terminal. Select your Proton installation or
   enter its path if it is outside Steam's default compatibility tools folder.
3. Choose **Update to stable** or **Update to nightly**. The tool saves the
   previous payload before replacing it. Set `PROTON_LOW_LATENCY_VERBOSE=1`
   to show full paths in the output. It updates
   only `files/lib/wine/dxvk-low-latency` and
   `files/lib/wine/vkd3d-low-latency`.
4. Launch the game directly through Steam or Faugus. If you used the old
   `proton_low_latency` launch prefix, remove that prefix. To select the
   updated DXVK in Steam, use `PROTON_DXVK_LOWLATENCY=1 %command%`.
   In Faugus, set `PROTON_DXVK_LOWLATENCY=1` in the game's environment.
   For supported Direct3D 12 builds, use `PROTON_VKD3D_LOWLATENCY=1`.

## Restore step by step

1. Close games using the Proton you plan to restore and run `proton_low_latency`.
2. Select the same Proton installation, then **Restore a backup**.
3. Choose DXVK or VKD3D, then select a saved version. For a backup created by an
   older updater, choose **Enter an existing backup path** and provide the
   actual payload directory containing `x86_64-windows` and `i386-windows`.
4. Confirm the restore. The tool also saves the version being replaced, so you
   can switch back again. Restoring one component leaves the other as installed.

Backups are grouped by Proton installation under
`${XDG_CACHE_HOME:-$HOME/.cache}/proton-low-latency/backups/`. If the original
bundled files were replaced before a backup was made, a clean copy of that
Proton build is needed to recover them. Proton manages DLLs in the game's Wine
prefix separately from the installed payload.

## Command line

```sh
proton_low_latency update "/path/to/Proton-CachyOS" nightly
proton_low_latency update "/path/to/Proton-CachyOS" stable
proton_low_latency restore "/path/to/Proton-CachyOS" dxvk
```

The restore command defaults to the most recent backup for that component.
Pass a backup payload directory as the last argument to select another version.

Nightly prefers the newest matching upstream GitHub Actions package, then a
published prerelease, then stable. Public Actions downloads use
[nightly.link](https://nightly.link/) and require no GitHub login. The updater
checks the artifact ZIP against GitHub's SHA-256 digest before extracting DLLs.
