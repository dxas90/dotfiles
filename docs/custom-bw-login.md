# custom-bw-login

Installs the Bitwarden CLIs if missing and logs in to the **Bitwarden Vault** (see `GLOSSARY.md`), either on the self-hosted server or the official one.

## Usage

```sh
custom-bw-login local        # bw  → self-hosted server ($BW_URL)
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

- `BW_USER`: Bitwarden account email.
- `BW_URL`: self-hosted server URL (only for `local` and `alt`).

Neither value is stored in this public repo. `chezmoi init` asks for them once per machine (`bitwarden.email` and `bitwarden.url` in `~/.config/chezmoi/chezmoi.toml`) and `~/.env-secrets` exports them. If they're unset, the script asks for them.
- `MY_DEBUG=true` or `MY_DEBUG=verbose`: trace the script.

Tool versions (`bw`, `rbw`) are pinned inside the script itself.
