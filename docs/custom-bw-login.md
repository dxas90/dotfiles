# custom-bw-login

Installs the Bitwarden CLIs if missing and logs in to the **Bitwarden Vault** (see `GLOSSARY.md`), either on the self-hosted server or the official one.

## Usage

```sh
custom-bw-login local        # bw  → self-hosted server (vault.example.com)
custom-bw-login remote       # bw  → official server (vault.bitwarden.com)
custom-bw-login alt          # rbw → self-hosted server
custom-bw-login alt-remote   # rbw → official server
```

The `bw` modes write the session key to `~/.bw_session`; persist it in a shell with:

```sh
source ~/.bw_session
```

The `rbw` modes configure rbw's server and email, then log in, unlock, and sync.

## Configuration

- `BW_USER`: Bitwarden account email (has a built-in default).
- `MY_DEBUG=true` or `MY_DEBUG=verbose`: trace the script.

Tool versions (`bw`, `rbw`) are pinned inside the script itself.
